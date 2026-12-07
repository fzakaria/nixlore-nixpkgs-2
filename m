From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd/state-migrations: init
Date: Mon, 07 Dec 2026 22:23:02 +0000
Message-ID: <598978.patch.d46fe7b5b314@nixpkgs.nixlore.dev>
In-Reply-To: <598978@nixpkgs.nixlore.dev>
References: <598978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598978/commits/d46fe7b5b3141b7cc4f853a83771e50d8147acbd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.stateMigrations.<name>` handles service state migrations, when enabled.
Can handle more frequent upgrades than `stateVersion`, and could streamline
upgrade migrations for services that so far rolled their own.

Compares the deployed version with the deployed version as stored in a file:

- On a fresh installation, it runs `onFreshInstall`.
- On an upgrade, it runs `backup`, then `onUpgrade`. `maxSkip` refuses an
  upgrade that skips a release series.
- On a downgrade, `onDowngrade` selects `refuse`, `warn` or `ignore`.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/modules/module-list.nix                 |   1 +
 .../system/boot/systemd/state-migrations.nix  | 467 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/state-migrations.nix              | 445 +++++++++++++++++
 4 files changed, 914 insertions(+)
 create mode 100644 nixos/modules/system/boot/systemd/state-migrations.nix
 create mode 100644 nixos/tests/state-migrations.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..47f3c391f77e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2056,6 +2056,7 @@
   ./system/boot/systemd/oomd.nix
   ./system/boot/systemd/repart.nix
   ./system/boot/systemd/shutdown.nix
+  ./system/boot/systemd/state-migrations.nix
   ./system/boot/systemd/sysupdate.nix
   ./system/boot/systemd/sysusers.nix
   ./system/boot/systemd/tmpfiles.nix
diff --git a/nixos/modules/system/boot/systemd/state-migrations.nix b/nixos/modules/system/boot/systemd/state-migrations.nix
new file mode 100644
index 000000000000..67041238ee5c
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/state-migrations.nix
@@ -0,0 +1,467 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    escapeShellArg
+    literalExpression
+    mapAttrs'
+    mkIf
+    mkOption
+    nameValuePair
+    optionalString
+    types
+    ;
+
+  cfg = config.systemd.stateMigrations;
+
+  # `EX_CONFIG`: can't use the state, change the configuration or state file
+  refusalStatus = 78;
+
+  enabled = lib.filterAttrs (_: m: m.enable) cfg;
+
+  migrationType = types.submodule (
+    { name, ... }:
+    {
+      options = {
+        units = mkOption {
+          type = types.listOf types.str;
+          readOnly = true;
+          default = [ "${name}-migrate-pre" ];
+          defaultText = lib.literalMD "names of the services this entry makes";
+          description = ''
+            Names of the services this entry makes when enabled.
+            Target `<name>-migrate` is not in this list.
+          '';
+        };
+
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Enable the migrations. You can enable this and update a package in
+            the same deployment.
+          '';
+        };
+
+        version = mkOption {
+          type = types.str;
+          description = ''
+            Version of the deployed application, normally `cfg.package.version`.
+            Migrations advance the recorded state to this version.
+          '';
+          example = literalExpression "config.services.pixelfed.package.version";
+        };
+
+        stateFile = mkOption {
+          type = types.path;
+          description = ''
+            File with the state version. Must live on the same storage as the
+            state, so restoring backups also restores their version record.
+          '';
+          example = "/var/lib/pixelfed/.nixos-state-migration";
+        };
+
+        freshInstallTest = mkOption {
+          type = types.nullOr types.lines;
+          default = null;
+          description = ''
+            Commands to check if we have state yet, if there is no `stateFile`.
+            If fresh, runs `onFreshInstall`.
+
+            Exit status 0 means "fresh", 1 means "already has data". Any other
+            status means we can't tell, and aborts the migration.
+          '';
+        };
+
+        installedVersion = mkOption {
+          type = types.nullOr types.lines;
+          default = null;
+          description = ''
+            Script to print the state version of an existing installation.
+            Aborts when this fails, or returns empty.
+          '';
+        };
+
+        onFreshInstall = mkOption {
+          type = types.lines;
+          default = "";
+          description = ''
+            Script run if we had no state yet.
+          '';
+        };
+
+        onUpgrade = mkOption {
+          type = types.lines;
+          default = "";
+          description = ''
+            Script for commands to run each upgrade.
+          '';
+        };
+
+        backup = mkOption {
+          type = types.lines;
+          default = "";
+          description = ''
+            Backup script; writes to the directory in the `BACKUP` env var.
+          '';
+        };
+
+        onDowngrade = mkOption {
+          type = types.enum [
+            "refuse"
+            "warn"
+            "ignore"
+          ];
+          default = "refuse";
+          description = ''
+            How to handle downgrades: `refuse` fails the migration (exit
+            status 78), `ignore` records the old version, `warn` also warns.
+          '';
+        };
+
+        maxSkip = mkOption {
+          type = types.nullOr (
+            types.enum [
+              "major"
+              "minor"
+            ]
+          );
+          default = null;
+          description = ''
+            Refuse upgrades when a release series is skipped.
+          '';
+        };
+
+        before = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          description = ''
+            Units to run after the migration, if they succeed.
+          '';
+          example = [ "phpfpm-pixelfed.service" ];
+        };
+
+        after = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          description = ''
+            Units the migration is ordered after.
+          '';
+        };
+
+        requires = mkOption {
+          type = types.listOf types.str;
+          default = [ ];
+          description = "Units the generated unit depends on.";
+        };
+
+        backupDir = mkOption {
+          type = types.path;
+          default = "/var/lib/nixos/state-migrations/${name}";
+          defaultText = literalExpression ''"/var/lib/nixos/state-migrations/''${name}"'';
+          description = ''
+            Directory where {option}`backup` writes.
+          '';
+        };
+
+        serviceConfig = mkOption {
+          type = types.attrs;
+          default = { };
+          description = ''
+            Extra service configuration for the generated unit. `Type`,
+            `RemainAfterExit`, `RestartPreventExitStatus` and `ExecStart` are
+            set by this module.
+          '';
+        };
+
+        path = mkOption {
+          type = types.listOf (types.either types.package types.str);
+          default = [ ];
+          description = "Packages added to `PATH` for the generated unit.";
+        };
+
+        environment = mkOption {
+          type = types.attrsOf (
+            types.nullOr (
+              types.oneOf [
+                types.str
+                types.path
+                types.package
+              ]
+            )
+          );
+          default = { };
+          description = "Environment variables set for the generated unit.";
+        };
+      };
+    }
+  );
+
+  # append so `path` comes first
+  runnerPath = lib.makeBinPath [ pkgs.coreutils ];
+
+  mkScript = name: text: pkgs.writeShellScript name ("set -e\n" + text);
+
+  renderBackup = name: m: ''
+    ${optionalString (m.backup != "") ''
+      BACKUP=${escapeShellArg "${m.backupDir}/upgrade-${m.version}"}
+      export BACKUP
+      rm -rf "$BACKUP"
+      mkdir -p "$BACKUP"
+      log "backing up into $BACKUP"
+      ${mkScript "${name}-backup" m.backup}
+    ''}
+  '';
+
+  # the argument (`$1`) switches phase
+  runner =
+    name: m:
+    pkgs.writeShellScript "${name}-state-migration" ''
+      set -e
+
+      export PATH="''${PATH:+$PATH:}${runnerPath}"
+
+      PHASE="$1"
+      MIGRATION_NAME=${escapeShellArg name}
+      MIGRATION_TO=${escapeShellArg m.version}
+      STATE_FILE=${escapeShellArg (toString m.stateFile)}
+      export MIGRATION_NAME MIGRATION_TO
+
+      log() {
+        echo "state-migration[$MIGRATION_NAME/$PHASE]: $*"
+      }
+
+      # check $1 sorts before $2
+      version_lt() {
+        [ "$1" != "$2" ] &&
+          [ "$(printf '%s\n%s\n' "$1" "$2" | sort -V | head -n1)" = "$1" ]
+      }
+
+      # first number of a dot-separated field, default 0
+      version_field() {
+        local f
+        f="$(printf '%s' "$1" | cut -d. -f"$2" | tr -cd '0-9')"
+        printf '%s' "''${f:-0}"
+      }
+
+      read_stamp() {
+        stamped_version=""
+        stamped_phase=""
+        stamped_previous=""
+        [ -e "$STATE_FILE" ] || return 0
+        while IFS='=' read -r key value; do
+          case "$key" in
+            version) stamped_version="$value" ;;
+            phase) stamped_phase="$value" ;;
+            previous) stamped_previous="$value" ;;
+          esac
+        done < "$STATE_FILE"
+      }
+
+      write_stamp() {
+        mkdir -p "$(dirname "$STATE_FILE")"
+        {
+          printf 'version=%s\n' "$1"
+          printf 'phase=%s\n' "$2"
+          if [ -n "''${3:-}" ]; then
+            printf 'previous=%s\n' "$3"
+          fi
+        } > "$STATE_FILE.tmp"
+        mv -f "$STATE_FILE.tmp" "$STATE_FILE"
+      }
+
+      # `onUpgrade`, from `FROM` to `MIGRATION_TO`
+      run_upgrade() {
+        ${optionalString (m.onUpgrade != "") (mkScript "${name}-on-upgrade" m.onUpgrade)}
+        write_stamp "$MIGRATION_TO" complete "$FROM"
+      }
+
+      read_stamp
+
+      if [ -z "$stamped_version" ]; then
+        ${
+          if m.freshInstallTest == null then
+            "fresh=1"
+          else
+            ''
+              if ${pkgs.writeShellScript "${name}-fresh-install-test" m.freshInstallTest}; then
+                fresh=1
+              else
+                status=$?
+                if [ "$status" -gt 1 ]; then
+                  log "cannot tell whether this installation is fresh: the test exited with status $status"
+                  exit "$status"
+                fi
+                fresh=0
+              fi
+            ''
+        }
+        if [ "$fresh" -eq 1 ]; then
+          log "fresh installation, initialising at version $MIGRATION_TO"
+          ${optionalString (m.onFreshInstall != "") (mkScript "${name}-fresh-install" m.onFreshInstall)}
+          write_stamp "$MIGRATION_TO" complete
+          exit 0
+        fi
+        ${
+          if m.installedVersion == null then
+            ''
+              log "existing installation without a recorded version, recording $MIGRATION_TO without migrating"
+              write_stamp "$MIGRATION_TO" complete
+              exit 0
+            ''
+          else
+            ''
+              status=0
+              detected="$(${mkScript "${name}-installed-version" m.installedVersion})" || status=$?
+              if [ "$status" -ne 0 ]; then
+                log "cannot tell which version this installation is at: the probe exited with status $status"
+                exit "$status"
+              fi
+              if [ -z "$detected" ]; then
+                log "cannot tell which version this installation is at: the probe printed nothing"
+                log "write version=<version> and phase=complete to $STATE_FILE by hand"
+                exit ${toString refusalStatus}
+              fi
+              log "existing installation without a recorded version, found version $detected"
+              if [ "$detected" = "$MIGRATION_TO" ]; then
+                write_stamp "$MIGRATION_TO" complete
+                exit 0
+              fi
+              stamped_version="$detected"
+              stamped_phase=complete
+            ''
+        }
+      fi
+
+      if [ "$stamped_version" = "$MIGRATION_TO" ]; then
+        if [ "$stamped_phase" = complete ]; then
+          log "state is already at version $MIGRATION_TO"
+          exit 0
+        fi
+      fi
+
+      if version_lt "$MIGRATION_TO" "$stamped_version"; then
+        ${
+          {
+            refuse = ''
+              log "refusing to move from version $stamped_version back to $MIGRATION_TO: these migrations are one-way"
+              exit ${toString refusalStatus}
+            '';
+            warn = ''
+              log "WARNING: moving from version $stamped_version back to $MIGRATION_TO without migrating; state may be incompatible"
+              write_stamp "$MIGRATION_TO" complete
+              exit 0
+            '';
+            ignore = ''
+              write_stamp "$MIGRATION_TO" complete
+              exit 0
+            '';
+          }
+          .${m.onDowngrade}
+        }
+      fi
+
+      if [ "$stamped_phase" != complete ]; then
+        log "$STATE_FILE records the unknown phase $stamped_phase; refusing to migrate to $MIGRATION_TO"
+        log "fix $STATE_FILE by hand"
+        exit ${toString refusalStatus}
+      fi
+
+      FROM="$stamped_version"
+      MIGRATION_FROM="$FROM"
+      export MIGRATION_FROM
+
+      ${optionalString (m.maxSkip != null) ''
+        from_major="$(version_field "$FROM" 1)"
+        to_major="$(version_field "$MIGRATION_TO" 1)"
+        from_minor="$(version_field "$FROM" 2)"
+        to_minor="$(version_field "$MIGRATION_TO" 2)"
+        if [ "$((to_major - from_major))" -gt 1 ]; then
+          log "refusing to upgrade from $FROM to $MIGRATION_TO: at least one major release series is skipped"
+          exit ${toString refusalStatus}
+        fi
+        ${optionalString (m.maxSkip == "minor") ''
+          if [ "$to_major" -eq "$from_major" ] && [ "$((to_minor - from_minor))" -gt 1 ]; then
+            log "refusing to upgrade from $FROM to $MIGRATION_TO: at least one minor release series is skipped"
+            exit ${toString refusalStatus}
+          fi
+          if [ "$((to_major - from_major))" -eq 1 ] && [ "$to_minor" -gt 0 ]; then
+            log "refusing to upgrade from $FROM to $MIGRATION_TO: at least one minor release series is skipped"
+            exit ${toString refusalStatus}
+          fi
+        ''}
+      ''}
+
+      log "migrating from $FROM to $MIGRATION_TO"
+      ${renderBackup name m}
+      run_upgrade
+    '';
+
+  commonUnit = name: m: phase: {
+    inherit (m) path environment;
+    serviceConfig = {
+      SyslogIdentifier = "${name}-migrate-${phase}";
+    }
+    // m.serviceConfig
+    // {
+      Type = "oneshot";
+      RemainAfterExit = true;
+      RestartPreventExitStatus = refusalStatus;
+    };
+  };
+
+  preUnits = mapAttrs' (
+    name: m:
+    nameValuePair "${name}-migrate-pre" (
+      lib.recursiveUpdate (commonUnit name m "pre") {
+        description = "State migrations for ${name} (pre-deploy)";
+        wantedBy = [ "multi-user.target" ];
+        inherit (m) after requires;
+        before = m.before;
+        requiredBy = m.before;
+        serviceConfig.ExecStart = "${runner name m} pre";
+      }
+    )
+  ) enabled;
+
+  targets = mapAttrs' (
+    name: m:
+    nameValuePair "${name}-migrate" {
+      description = "${name} and its state migrations";
+      wantedBy = [ "multi-user.target" ];
+      wants = [
+        "${name}-migrate-pre.service"
+      ]
+      ++ m.before;
+    }
+  ) enabled;
+
+in
+{
+  options.systemd.stateMigrations = mkOption {
+    type = types.attrsOf migrationType;
+    default = { };
+    description = ''
+      Migrations for state when deploying a new version, if `enable`d.
+    '';
+  };
+
+  config = mkIf (enabled != { }) {
+    assertions = lib.concatLists (
+      lib.mapAttrsToList (name: m: [
+        {
+          assertion = m.version != "";
+          message = "systemd.stateMigrations.${name}.version must not be empty.";
+        }
+      ]) enabled
+    );
+
+    systemd.services = preUnits;
+    systemd.targets = targets;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..a47668016fc5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1758,6 +1758,7 @@ in
   starship = runTest ./starship.nix;
   startx = import ./startx.nix { inherit pkgs runTest; };
   stash = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stash.nix { };
+  state-migrations = runTest ./state-migrations.nix;
   static-web-server = runTest ./web-servers/static-web-server.nix;
   step-ca = handleTestOn [ "x86_64-linux" ] ./step-ca.nix { };
   steve = runTest ./steve;
diff --git a/nixos/tests/state-migrations.nix b/nixos/tests/state-migrations.nix
new file mode 100644
index 000000000000..b2bc2ebf89aa
--- /dev/null
+++ b/nixos/tests/state-migrations.nix
@@ -0,0 +1,445 @@
+{ ... }:
+
+# Try `systemd.stateMigrations` on fake applications with just a data file
+
+let
+  stateDir = "/var/lib/fakeapp";
+  events = "${stateDir}/events";
+  dataFile = "${stateDir}/data";
+  stamp = "${stateDir}/.nixos-state-migration";
+
+  record = tag: "echo ${tag} >> ${events}";
+
+  # for nodes guarded by a `backup`
+  guardedDir = "/var/lib/guarded";
+  guardedEvents = "${guardedDir}/events";
+  guardedData = "${guardedDir}/data";
+  guardedStamp = "${guardedDir}/.nixos-state-migration";
+  guardedBackups = "/var/lib/guarded-backups";
+  guardedRecord = tag: "echo ${tag} >> ${guardedEvents}";
+  retry = {
+    Restart = "on-failure";
+    RestartMode = "direct";
+    RestartSec = "1s";
+  };
+in
+{
+  name = "state-migrations";
+
+  nodes.machine =
+    {
+      config,
+      lib,
+      pkgs,
+      ...
+    }:
+    let
+      version = config.systemd.stateMigrations.fakeapp.version;
+    in
+    {
+      systemd.tmpfiles.rules = [ "d ${stateDir} 0755 root root - -" ];
+
+      systemd.services.fakeapp = {
+        description = "Fake application ${version}";
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "notify";
+          NotifyAccess = "all";
+          ExecStart = pkgs.writeShellScript "fakeapp-${version}" ''
+            ${record "app-start-${version}"}
+            ${config.systemd.package}/bin/systemd-notify --ready
+            exec sleep infinity
+          '';
+        };
+      };
+
+      systemd.stateMigrations.disabled = {
+        version = "1.0.0";
+        stateFile = "/var/lib/disabled/.nixos-state-migration";
+      };
+
+      systemd.stateMigrations.fakeapp = {
+        enable = true;
+        version = lib.mkDefault "1.0.0";
+        stateFile = stamp;
+        before = [ "fakeapp.service" ];
+        backupDir = "${stateDir}/backup";
+
+        freshInstallTest = "test ! -e ${dataFile}";
+        onFreshInstall = ''
+          ${record "fresh"}
+          echo seeded > ${dataFile}
+        '';
+        backup = "cp ${dataFile} $BACKUP/data";
+        onUpgrade = lib.mkDefault (record "on-upgrade");
+      };
+
+      specialisation = {
+        v2.configuration.systemd.stateMigrations.fakeapp.version = "2.0.0";
+        v3.configuration.systemd.stateMigrations.fakeapp.version = "3.0.0";
+
+        # failing upgrade
+        failing.configuration.systemd.stateMigrations.fakeapp = {
+          version = "4.0.0";
+          onUpgrade = ''
+            ${record "on-upgrade-fail"}
+            exit 7
+          '';
+        };
+
+        # 3.0.0 -> 9.0.0 skips major releases
+        skipping.configuration.systemd.stateMigrations.fakeapp = {
+          version = "9.0.0";
+          maxSkip = "major";
+        };
+
+        # control for `skipping`: the same jump without skip limit
+        bigJump.configuration.systemd.stateMigrations.fakeapp.version = "9.0.0";
+
+        # an upgrade that fails on first try, like before a credential is there
+        flaky.configuration = {
+          systemd.stateMigrations.fakeapp = {
+            version = "10.0.0";
+            onUpgrade = ''
+              if [ ! -e ${stateDir}/flaked ]; then
+                touch ${stateDir}/flaked
+                ${record "flake"}
+                exit 1
+              fi
+              ${record "on-upgrade"}
+            '';
+            serviceConfig = retry;
+          };
+          systemd.services.fakeapp-migrate-pre.unitConfig.StartLimitIntervalSec = 0;
+        };
+
+        # downgrade with retry
+        flakyDowngrade.configuration = {
+          systemd.stateMigrations.fakeapp = {
+            version = "9.0.0";
+            serviceConfig = retry;
+          };
+          systemd.services.fakeapp-migrate-pre.unitConfig.StartLimitIntervalSec = 0;
+        };
+      };
+    };
+
+  nodes.guarded =
+    {
+      config,
+      lib,
+      pkgs,
+      ...
+    }:
+    let
+      version = config.systemd.stateMigrations.guarded.version;
+    in
+    {
+      users.users.guarded = {
+        isSystemUser = true;
+        group = "guarded";
+      };
+      users.groups.guarded = { };
+
+      systemd.tmpfiles.rules = [
+        "d ${guardedDir} 0755 guarded guarded - -"
+        "f ${guardedEvents} 0666 guarded guarded - -"
+        "d ${guardedBackups} 0700 guarded guarded - -"
+      ];
+
+      systemd.services.guarded = {
+        description = "Guarded application ${version}";
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "notify";
+          NotifyAccess = "all";
+          ExecStart = pkgs.writeShellScript "guarded-${version}" ''
+            ${guardedRecord "app-start-${version}"}
+            ${config.systemd.package}/bin/systemd-notify --ready
+            exec sleep infinity
+          '';
+        };
+      };
+
+      systemd.stateMigrations.guarded = {
+        enable = true;
+        version = lib.mkDefault "1.0.0";
+        stateFile = guardedStamp;
+        before = [ "guarded.service" ];
+        backupDir = guardedBackups;
+        serviceConfig.User = "guarded";
+
+        freshInstallTest = "test ! -e ${guardedData}";
+        installedVersion = "cat ${guardedData}";
+        onFreshInstall = ''
+          ${guardedRecord "fresh"}
+          echo 1.0.0 > ${guardedData}
+        '';
+        backup = ''
+          ${guardedRecord "backup"}
+          cp ${guardedData} "$BACKUP/data"
+        '';
+        onUpgrade = lib.mkDefault ''
+          ${guardedRecord "on-upgrade-$MIGRATION_FROM"}
+          echo ${version} > ${guardedData}
+        '';
+      };
+
+      specialisation = {
+        v1.configuration.systemd.stateMigrations.guarded.version = "1.0.0";
+        v2.configuration.systemd.stateMigrations.guarded.version = "2.0.0";
+        v4.configuration.systemd.stateMigrations.guarded.version = "4.0.0";
+
+        # an upgrade with retry, fails the first time
+        flaky.configuration = {
+          systemd.stateMigrations.guarded = {
+            version = "3.0.0";
+            onUpgrade = ''
+              if [ ! -e ${guardedDir}/flaked ]; then
+                touch ${guardedDir}/flaked
+                ${guardedRecord "flake"}
+                exit 1
+              fi
+              ${guardedRecord "on-upgrade-$MIGRATION_FROM"}
+              echo 3.0.0 > ${guardedData}
+            '';
+            serviceConfig = retry;
+          };
+          systemd.services.guarded-migrate-pre.unitConfig.StartLimitIntervalSec = 0;
+        };
+      };
+    };
+
+  testScript =
+    # python
+    ''
+      PRE = "fakeapp-migrate-pre.service"
+
+
+      def switch(name: str, node=machine) -> int:
+          status, out = node.execute(
+              f"/run/booted-system/specialisation/{name}/bin/switch-to-configuration switch"
+          )
+          print(out)
+          return status
+
+
+      def restart_all() -> None:
+          machine.succeed(f"systemctl restart {PRE} fakeapp.service")
+
+
+      def events() -> list[str]:
+          return machine.succeed("cat ${events}").split()
+
+
+      def stamp() -> dict[str, str]:
+          out = machine.succeed("cat ${stamp}").strip()
+          return dict(line.split("=", 1) for line in out.splitlines())
+
+
+      def exit_status(unit: str, node=machine) -> int:
+          return int(node.succeed(f"systemctl show -p ExecMainStatus --value {unit}").strip())
+
+
+      def n_restarts(unit: str, node=machine) -> int:
+          return int(node.succeed(f"systemctl show -p NRestarts --value {unit}").strip())
+
+
+      def unit_log(unit: str, node=machine) -> str:
+          # one journal holds every test phase, so grep would find earlier runs
+          invocation = node.succeed(f"systemctl show -p InvocationID --value {unit}").strip()
+          assert invocation, f"{unit} has no InvocationID"
+          return node.succeed(f"journalctl --no-pager _SYSTEMD_INVOCATION_ID={invocation}")
+
+
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_unit("fakeapp.service")
+
+      with subtest("an entry that is not enabled makes no units"):
+          machine.fail("systemctl cat disabled-migrate-pre.service")
+          machine.fail("systemctl cat disabled-migrate.target")
+
+      with subtest("fresh installation"):
+          t.assertEqual(events(), ["fresh", "app-start-1.0.0"])
+          t.assertEqual(stamp(), {"version": "1.0.0", "phase": "complete"})
+          t.assertEqual(machine.succeed("cat ${dataFile}").strip(), "seeded")
+
+      with subtest("unchanged version is a no-op"):
+          before = events()
+          restart_all()
+          t.assertIn("state is already at version 1.0.0", unit_log(PRE))
+          # Only the application restart the transaction asked for.
+          t.assertEqual(events()[len(before) :], ["app-start-1.0.0"])
+
+      with subtest("an upgrade runs its hook before the restart"):
+          before = events()
+          t.assertEqual(switch("v2"), 0)
+          t.assertEqual(
+              events()[len(before) :],
+              ["on-upgrade", "app-start-2.0.0"],
+          )
+          t.assertEqual(stamp(), {"version": "2.0.0", "phase": "complete", "previous": "1.0.0"})
+
+      with subtest("backup was taken"):
+          t.assertEqual(machine.succeed("cat ${stateDir}/backup/upgrade-2.0.0/data").strip(), "seeded")
+
+      with subtest("re-running the migration changes nothing"):
+          before = events()
+          restart_all()
+          t.assertEqual(events()[len(before) :], ["app-start-2.0.0"])
+          t.assertEqual(stamp(), {"version": "2.0.0", "phase": "complete", "previous": "1.0.0"})
+
+      with subtest("the next upgrade runs its hook again"):
+          before = events()
+          t.assertEqual(switch("v3"), 0)
+          t.assertEqual(
+              events()[len(before) :],
+              ["on-upgrade", "app-start-3.0.0"],
+          )
+          t.assertEqual(stamp(), {"version": "3.0.0", "phase": "complete", "previous": "2.0.0"})
+
+      with subtest("a failing upgrade stops the app"):
+          before = events()
+          t.assertNotEqual(switch("failing"), 0)
+          t.assertEqual(events()[len(before) :], ["on-upgrade-fail"])
+          machine.succeed(f"systemctl is-failed {PRE}")
+          machine.fail("systemctl is-active fakeapp.service")
+          t.assertEqual(stamp(), {"version": "3.0.0", "phase": "complete", "previous": "2.0.0"})
+          # Not the refusal status, so `Restart=on-failure` still retries it.
+          t.assertEqual(exit_status(PRE), 7)
+
+      with subtest("recovering by redeploying the version that is on disk"):
+          before = events()
+          t.assertEqual(switch("v3"), 0)
+          t.assertEqual(events()[len(before) :], ["app-start-3.0.0"])
+
+      with subtest("downgrade is refused"):
+          before = events()
+          t.assertNotEqual(switch("v2"), 0)
+          machine.succeed(f"systemctl is-failed {PRE}")
+          machine.fail("systemctl is-active fakeapp.service")
+          t.assertIn("refusing to move from version 3.0.0 back to 2.0.0", unit_log(PRE))
+          # The refusal status, which `RestartPreventExitStatus` keeps from a retry.
+          t.assertEqual(exit_status(PRE), 78)
+          t.assertEqual(events()[len(before) :], [])
+          t.assertEqual(stamp(), {"version": "3.0.0", "phase": "complete", "previous": "2.0.0"})
+
+      with subtest("skipping a release series is refused"):
+          before = events()
+          t.assertNotEqual(switch("skipping"), 0)
+          machine.succeed(f"systemctl is-failed {PRE}")
+          t.assertIn("at least one major release series is skipped", unit_log(PRE))
+          t.assertEqual(exit_status(PRE), 78)
+          t.assertEqual(events()[len(before) :], [])
+          t.assertEqual(stamp(), {"version": "3.0.0", "phase": "complete", "previous": "2.0.0"})
+
+      with subtest("control: the same jump is allowed without a skip limit"):
+          before = events()
+          t.assertEqual(switch("bigJump"), 0)
+          t.assertEqual(
+              events()[len(before) :],
+              ["on-upgrade", "app-start-9.0.0"],
+          )
+          t.assertEqual(stamp(), {"version": "9.0.0", "phase": "complete", "previous": "3.0.0"})
+
+      with subtest("an existing installation without a stamp is backfilled, not reinitialised"):
+          before = events()
+          machine.succeed("rm ${stamp}")
+          restart_all()
+          t.assertEqual(events()[len(before) :], ["app-start-9.0.0"])
+          t.assertEqual(stamp(), {"version": "9.0.0", "phase": "complete"})
+          t.assertIn("without a recorded version", unit_log(PRE))
+
+      with subtest("control: without data it is treated as a fresh installation"):
+          before = events()
+          machine.succeed("rm ${stamp} ${dataFile}")
+          restart_all()
+          t.assertEqual(events()[len(before) :], ["fresh", "app-start-9.0.0"])
+          t.assertEqual(stamp(), {"version": "9.0.0", "phase": "complete"})
+
+      with subtest("a retried failure keeps the start job of the app"):
+          before = events()
+          t.assertEqual(switch("flaky"), 0)
+          t.assertEqual(
+              events()[len(before) :],
+              ["flake", "on-upgrade", "app-start-10.0.0"],
+          )
+          t.assertEqual(n_restarts(PRE), 1)
+          t.assertEqual(stamp(), {"version": "10.0.0", "phase": "complete", "previous": "9.0.0"})
+
+      with subtest("a refusal is not retried"):
+          before = events()
+          t.assertNotEqual(switch("flakyDowngrade"), 0)
+          t.assertEqual(exit_status(PRE), 78)
+          # Past `RestartSec`, so a retry would have shown.
+          machine.sleep(3)
+          machine.succeed(f"systemctl is-failed {PRE}")
+          t.assertEqual(n_restarts(PRE), 0)
+          t.assertEqual(events()[len(before) :], [])
+          t.assertEqual(switch("flaky"), 0)
+
+
+      GUARDED_PRE = "guarded-migrate-pre.service"
+
+
+      def guarded_events() -> list[str]:
+          return guarded.succeed("cat ${guardedEvents}").split()
+
+
+      def guarded_stamp() -> dict[str, str]:
+          out = guarded.succeed("cat ${guardedStamp}").strip()
+          return dict(line.split("=", 1) for line in out.splitlines())
+
+
+      guarded.wait_for_unit("guarded.service")
+
+      with subtest("guarded: an upgrade makes a backup"):
+          t.assertEqual(guarded_events(), ["fresh", "app-start-1.0.0"])
+          before = guarded_events()
+          t.assertEqual(switch("v2", guarded), 0)
+          t.assertEqual(
+              guarded_events()[len(before) :],
+              ["backup", "on-upgrade-1.0.0", "app-start-2.0.0"],
+          )
+          t.assertEqual(guarded_stamp(), {"version": "2.0.0", "phase": "complete", "previous": "1.0.0"})
+          t.assertEqual(guarded.succeed("cat ${guardedBackups}/upgrade-2.0.0/data").strip(), "1.0.0")
+
+      with subtest("guarded: a retried failure makes the backup again"):
+          before = guarded_events()
+          t.assertEqual(switch("flaky", guarded), 0)
+          t.assertEqual(
+              guarded_events()[len(before) :],
+              ["backup", "flake", "backup", "on-upgrade-2.0.0", "app-start-3.0.0"],
+          )
+          t.assertEqual(n_restarts(GUARDED_PRE, guarded), 1)
+          t.assertEqual(guarded_stamp(), {"version": "3.0.0", "phase": "complete", "previous": "2.0.0"})
+
+      with subtest("guarded: an existing installation without a stamp gets a guarded first upgrade"):
+          guarded.succeed("rm ${guardedStamp}")
+          before = guarded_events()
+          t.assertEqual(switch("v4", guarded), 0)
+          t.assertIn("found version 3.0.0", unit_log(GUARDED_PRE, guarded))
+          t.assertEqual(
+              guarded_events()[len(before) :],
+              ["backup", "on-upgrade-3.0.0", "app-start-4.0.0"],
+          )
+          t.assertEqual(guarded_stamp(), {"version": "4.0.0", "phase": "complete", "previous": "3.0.0"})
+          t.assertEqual(guarded.succeed("cat ${guardedBackups}/upgrade-4.0.0/data").strip(), "3.0.0")
+
+      with subtest("guarded: a probe that prints nothing refuses"):
+          guarded.succeed("rm ${guardedStamp}", ": > ${guardedData}")
+          before = guarded_events()
+          guarded.fail(f"systemctl restart {GUARDED_PRE} guarded.service")
+          t.assertEqual(exit_status(GUARDED_PRE, guarded), 78)
+          guarded.fail("systemctl is-active guarded.service")
+          guarded.fail("test -e ${guardedStamp}")
+          t.assertEqual(guarded_events()[len(before) :], [])
+
+      with subtest("guarded: a probe that finds the deployed version records it"):
+          guarded.succeed("echo 4.0.0 > ${guardedData}")
+          before = guarded_events()
+          guarded.succeed(f"systemctl restart {GUARDED_PRE} guarded.service")
+          t.assertEqual(guarded_events()[len(before) :], ["app-start-4.0.0"])
+          t.assertEqual(guarded_stamp(), {"version": "4.0.0", "phase": "complete"})
+    '';
+}
