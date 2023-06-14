From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: add `upgradeFrom` option
Date: Wed, 14 Jun 2023 22:23:28 +0000
Message-ID: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
In-Reply-To: <237838@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838/commits/73f69a43198d9579899acd3f9348d75947f6fcf4
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With accompanying nixos vm test.
---
 .../manual/release-notes/rl-2311.section.md   |   2 +
 .../modules/services/databases/postgresql.md  |  75 ++++-----
 .../modules/services/databases/postgresql.nix | 149 +++++++++++++++++-
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/postgresql-upgrade.nix            | 144 +++++++++++++++++
 pkgs/servers/sql/postgresql/default.nix       |   1 +
 6 files changed, 318 insertions(+), 54 deletions(-)
 create mode 100644 nixos/tests/postgresql-upgrade.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 94471eddf168..3f19f60d4f7a 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -100,6 +100,8 @@ The module update takes care of the new config syntax and the data itself (user
 
 - `programs.gnupg.agent.pinentryFlavor` is now set in `/etc/gnupg/gpg-agent.conf`, and will no longer take precedence over a `pinentry-program` set in `~/.gnupg/gpg-agent.conf`.
 
+- `services.postgresql` gained `upgradeFrom` and `analyzeAfterUpgrade` options to specify upgrades from prior postgresql versions.
+
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
 
 - The `qemu-vm.nix` module by default now identifies block devices via
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 4d66ee38be42..418c7aeca6bc 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -42,68 +42,51 @@ services.postgresql.dataDir = "/data/postgresql";
 ## Upgrading {#module-services-postgres-upgrading}
 
 ::: {.note}
-The steps below demonstrate how to upgrade from an older version to `pkgs.postgresql_13`.
+The steps below demonstrate how to upgrade from an older version to `pkgs.postgresql_15`.
 These instructions are also applicable to other versions.
 :::
 
-Major PostgreSQL upgrades require a downtime and a few imperative steps to be called. This is the case because
-each major version has some internal changes in the databases' state during major releases. Because of that,
+Major PostgreSQL upgrades require a downtime. This is the case because each major version
+has some internal changes in the databases' state during major releases. Because of that,
 NixOS places the state into {file}`/var/lib/postgresql/&lt;version&gt;` where each `version`
 can be obtained like this:
 ```
 $ nix-instantiate --eval -A postgresql_13.psqlSchema
 "13"
 ```
-For an upgrade, a script like this can be used to simplify the process:
+For an upgrade, the `services.postgresql.upgradeFrom` option can be used:
 ```
 { config, pkgs, ... }:
 {
-  environment.systemPackages = [
-    (let
-      # XXX specify the postgresql package you'd like to upgrade to.
-      # Do not forget to list the extensions you need.
-      newPostgres = pkgs.postgresql_13.withPackages (pp: [
-        # pp.plv8
-      ]);
-    in pkgs.writeScriptBin "upgrade-pg-cluster" ''
-      set -eux
-      # XXX it's perhaps advisable to stop all services that depend on postgresql
-      systemctl stop postgresql
-
-      export NEWDATA="/var/lib/postgresql/${newPostgres.psqlSchema}"
-
-      export NEWBIN="${newPostgres}/bin"
-
-      export OLDDATA="${config.services.postgresql.dataDir}"
-      export OLDBIN="${config.services.postgresql.package}/bin"
-
-      install -d -m 0700 -o postgres -g postgres "$NEWDATA"
-      cd "$NEWDATA"
-      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA"
-
-      sudo -u postgres $NEWBIN/pg_upgrade \
-        --old-datadir "$OLDDATA" --new-datadir "$NEWDATA" \
-        --old-bindir $OLDBIN --new-bindir $NEWBIN \
-        "$@"
-    '')
-  ];
-}
-```
+  services.postgresql = {
+    package = pkgs.postgresql_15;
+
+    upgradeFrom = {
+      package = pkgs.postgresql_13;
+
+      # You may specify a different location of the old data directory
 
-The upgrade process is:
+      # If you had configured it elsewhere. The default is
+      # config.services.postgresql.dataDir
+      # settings.old-datadir = "/mnt/postgresql/13";
 
-  1. Rebuild nixos configuration with the configuration above added to your {file}`configuration.nix`. Alternatively, add that into separate file and reference it in `imports` list.
-  2. Login as root (`sudo su -`)
-  3. Run `upgrade-pg-cluster`. It will stop old postgresql, initialize a new one and migrate the old one to the new one. You may supply arguments like `--jobs 4` and `--link` to speedup migration process. See <https://www.postgresql.org/docs/current/pgupgrade.html> for details.
-  4. Change postgresql package in NixOS configuration to the one you were upgrading to via [](#opt-services.postgresql.package). Rebuild NixOS. This should start new postgres using upgraded data directory and all services you stopped during the upgrade.
-  5. After the upgrade it's advisable to analyze the new cluster.
+      # No other flags are specified by default.
+      # If you want to use the --link option, for instance:
+      # settings.link = true;
+    };
+
+    # pg_upgrade recommends a vacuum and analyze after an upgrade
+    # This is on by default, but it can be disabled:
+    # analyzeAfterUpgrade = false;
+  };
+}
+```
 
-       - For PostgreSQL ≥ 14, use the `vacuumdb` command printed by the upgrades script.
-       - For PostgreSQL < 14, run (as `su -l postgres` in the [](#opt-services.postgresql.dataDir), in this example {file}`/var/lib/postgresql/13`):
+The next `nixos-rebuild switch` will restart the postgresql systemd service and do the upgrade during pre-start.
+Subsequent restarts of the systemd postgresql service will not attempt another upgrade.
+The previous data directory is kept intact and the upgraded state will be in `config.services.postgresql.dataDir`.
 
-         ```
-         $ ./analyze_new_cluster.sh
-         ```
+`pg_upgrade` also provides the following means of removing the old state. The `upgradeFrom` postgresql option does not do this by default.
 
      ::: {.warning}
      The next step removes the old state-directory!
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index a7016bbee3a8..bc200888a9cd 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -20,6 +20,13 @@ let
       then base
       else base.withPackages (_: cfg.extraPlugins);
 
+  defaultPackageVersion =
+    if versionAtLeast config.system.stateVersion "22.05" then "14"
+    else if versionAtLeast config.system.stateVersion "21.11" then "13"
+    else if versionAtLeast config.system.stateVersion "20.03" then "11"
+    else if versionAtLeast config.system.stateVersion "17.09" then "9_6"
+    else "9_5";
+
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
@@ -36,6 +43,104 @@ let
 
   groupAccessAvailable = versionAtLeast postgresql.version "11.0";
 
+  upgradeScript =
+    pkgs.writeShellApplication {
+      name = "upgrade.sh";
+      text = with cfg.upgradeFrom; ''
+        # There is no old version to upgrade from - noop
+        if ! [[ -d "${settings.old-datadir}" ]]; then
+          echo "No old datadir to upgrade from (expecting ${settings.old-datadir})"
+          exit 0
+        fi
+
+        if [[ -f "${settings.old-datadir}/.upgraded" ]]; then
+          echo "Old data dir found, but was already migrated. Please remove the old path '${settings.old-datadir}' to suppress this message." >&2
+          exit 0
+        fi
+
+        pushd "${settings.old-datadir}"
+        ${settings.new-bindir}/pg_upgrade ${lib.cli.toGNUCommandLineShell {} settings}
+        popd
+        touch "${settings.new-datadir}/.post_upgrade" "${settings.old-datadir}/.upgraded"
+      '';
+    };
+
+  upgradeOptions = upgrade: {
+    options = {
+      package = mkOption {
+        type = types.package;
+        default = pkgs."postgresql_${defaultPackageVersion}";
+        defaultText = literalExpression ''pkgs.postgresql_${defaultPackageVersion}'';
+        description = lib.mdDoc "Package to upgrade from";
+      };
+
+      settings = mkOption {
+        type = types.submodule {
+          freeformType = types.attrsOf (types.oneOf [
+            types.bool
+            types.str
+            types.path
+            (types.listOf lib.types.str)
+          ]) // {
+            description = lib.mdDoc
+              "Type of flags accepted by pg_upgrade (see [pg_upgrade](https://www.postgresql.org/docs/current/pgupgrade.html))";
+          };
+
+          options = {
+            old-datadir = mkOption {
+              type = types.path;
+              default = "/var/lib/postgresql/${upgrade.config.package.psqlSchema}";
+              defaultText = literalExpression
+                ''"/var/lib/postgresql/''${config.services.postgresql.upgradeFrom.package.psqlSchema}"'';
+              example = "/mnt/postgresql/13";
+              description = lib.mdDoc ''
+                Location of the existing data directory.
+                It won't be deleted in the upgrade process.
+                See the [pg_upgrade docs](https://www.postgresql.org/docs/current/pgupgrade.html).
+              '';
+            };
+
+            new-datadir = mkOption {
+              type = types.path;
+              default = cfg.dataDir;
+              defaultText = literalExpression "config.services.postgresql.dataDir";
+              example = "/mnt/postgresql/15";
+              description = lib.mdDoc ''
+                The desired destination for the upgraded data directory.
+                See the [pg_upgrade docs](https://www.postgresql.org/docs/current/pgupgrade.html).
+              '';
+            };
+
+            old-bindir = mkOption {
+              type = types.path;
+              default = "${upgrade.config.package}/bin";
+              defaultText = literalExpression
+                ''"''${config.services.postgresql.upgradeFrom.package}/bin"'';
+              example = "/usr/bin";
+              description = lib.mdDoc ''
+                Dirname of the old postgres binary to upgrade from.
+                See the [pg_upgrade docs](https://www.postgresql.org/docs/current/pgupgrade.html).
+              '';
+            };
+
+            new-bindir = mkOption {
+              type = types.path;
+              default = "${config.services.postgresql.package}/bin";
+              defaultText = literalExpression
+                ''"''${config.services.postgresql.package}/bin"'';
+              example = literalExample ''"''${pkgs.postgresql_14}/bin"'';
+              description = lib.mdDoc ''
+                Dirname of the new postgres binary to upgrade to.
+                See the [pg_upgrade docs](https://www.postgresql.org/docs/current/pgupgrade.html).
+              '';
+            };
+          };
+        };
+        example = literalExpression ''{ link = true; }'';
+        description = lib.mdDoc "Flags to provide `pg_upgrade`";
+      };
+    };
+  };
 in
 
 {
@@ -428,7 +533,21 @@ in
           PostgreSQL superuser account to use for various operations. Internal since changing
           this value would lead to breakage while setting up databases.
         '';
-        };
+      };
+
+      upgradeFrom = mkOption {
+        type = types.nullOr (types.submodule upgradeOptions);
+        default = null;
+        description = lib.mdDoc "Settings related to automatically upgrading from a previous version";
+      };
+
+      analyzeAfterUpgrade = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Whether to run `vacuumdb --all --analyze-in-stages` after an successful upgrade as pg_upgrade suggests.
+        '';
+      };
     };
 
   };
@@ -437,6 +556,13 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [{
+      assertion = null != cfg.upgradeFrom
+        -> cfg.upgradeFrom.settings.new-bindir == "${cfg.package}/bin"
+        -> cfg.upgradeFrom.settings.old-bindir == "${cfg.upgradeFrom.package}/bin"
+        -> lib.versionOlder cfg.upgradeFrom.package.version cfg.package.version;
+      message = "Refusing to downgrade postgresql data from ${cfg.package.version} to ${cfg.upgradeFrom.package.version}";
+    }];
 
     services.postgresql.settings =
       {
@@ -450,12 +576,10 @@ in
       };
 
     services.postgresql.package = let
-        mkThrow = ver: throw "postgresql_${ver} was removed, please upgrade your postgresql version.";
-        base = if versionAtLeast config.system.stateVersion "22.05" then pkgs.postgresql_14
-            else if versionAtLeast config.system.stateVersion "21.11" then pkgs.postgresql_13
-            else if versionAtLeast config.system.stateVersion "20.03" then pkgs.postgresql_11
-            else if versionAtLeast config.system.stateVersion "17.09" then mkThrow "9_6"
-            else mkThrow "9_5";
+      base = if lib.versionAtLeast defaultPackageVersion "11"
+        then pkgs."postgresql_${defaultPackageVersion}"
+        else throw
+          "postgresql_${defaultPackageVersion} was removed, please upgrade your postgresql version.";
     in
       # Note: when changing the default, make it conditional on
       # ‘system.stateVersion’ to maintain compatibility with existing
@@ -510,6 +634,8 @@ in
               # Initialise the database.
               initdb -U ${cfg.superUser} ${concatStringsSep " " cfg.initdbArgs}
 
+              ${optionalString (null != cfg.upgradeFrom) (getExe upgradeScript)}
+
               # See postStart!
               touch "${cfg.dataDir}/.first_startup"
             fi
@@ -531,7 +657,14 @@ in
                 sleep 0.1
             done
 
-            if test -e "${cfg.dataDir}/.first_startup"; then
+            if [ -e "${cfg.dataDir}/.first_startup" ]; then
+              if [ -e "${cfg.dataDir}/.post_upgrade" ]; then
+                '' + optionalString cfg.analyzeAfterUpgrade ''
+                  vacuumdb --port=${toString cfg.port} --all --analyze-in-stages
+                '' + ''
+                rm -f "${cfg.dataDir}/.post_upgrade"
+              fi
+
               ${optionalString (cfg.initialScript != null) ''
                 $PSQL -f "${cfg.initialScript}" -d postgres
               ''}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f7f57b3268ef..6242e78b3841 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -627,6 +627,7 @@ in {
   apache_datasketches = handleTest ./apache_datasketches.nix {};
   postgresql = handleTest ./postgresql.nix {};
   postgresql-jit = handleTest ./postgresql-jit.nix {};
+  postgresql-upgrade = handleTest ./postgresql-upgrade.nix {};
   postgresql-wal-receiver = handleTest ./postgresql-wal-receiver.nix {};
   powerdns = handleTest ./powerdns.nix {};
   powerdns-admin = handleTest ./powerdns-admin.nix {};
diff --git a/nixos/tests/postgresql-upgrade.nix b/nixos/tests/postgresql-upgrade.nix
new file mode 100644
index 000000000000..b1ea6f682f58
--- /dev/null
+++ b/nixos/tests/postgresql-upgrade.nix
@@ -0,0 +1,144 @@
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../.. { inherit system config; }
+}:
+
+let
+  lib = pkgs.lib;
+
+  inherit (import ../lib/testing-python.nix { inherit system pkgs; })
+    makeTest;
+
+  pgPackages = lib.filterAttrs (_: p: !p.jitSupport)
+    (import ../../pkgs/servers/sql/postgresql pkgs);
+
+  end = lib.last (lib.mapAttrsToList lib.nameValuePair pgPackages);
+
+  startPackages = lib.attrsets.removeAttrs pgPackages [ end.name ];
+
+  mkInsert = package: pkgs.writeShellApplication {
+    name = "insert";
+    runtimeInputs = [ package pkgs.gnugrep ];
+    text = ''
+      run_sql() {
+        su -c 'psql testdb -At -v ON_ERROR_STOP=1' postgres
+      }
+
+      run_sql <<- 'QUERY'
+        CREATE TABLE books (
+          title   text,
+          author  text,
+          year    int
+        );
+
+        INSERT INTO books (title, author, year) VALUES
+        ('Do Androids Dream Of Electric Sheep?', 'Philip K. Dick', 1968),
+        ('Neuromancer', 'William Gibson', 1984),
+        ('Cryptonomicon', 'Neal Stephenson', 1999),
+        ('Accelerando', 'Charles Stross', 2005);
+      QUERY
+    '';
+  };
+
+  verify = pkgs.writeShellApplication {
+    name = "verify";
+    runtimeInputs = [ end.value pkgs.gnugrep ];
+    text = ''
+      run_sql() {
+        su -c 'psql testdb -At -v ON_ERROR_STOP=1' postgres
+      }
+
+      die() {
+        echo "$1" >&2 && exit 1
+      }
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No author found 1'
+        SELECT exists(SELECT * FROM books WHERE author = 'Philip K. Dick');
+      QUERY
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No title found'
+        SELECT exists(SELECT * FROM books WHERE title = 'Neuromancer');
+      QUERY
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No year found'
+        SELECT exists(SELECT * FROM books WHERE year = 1999);
+      QUERY
+
+      run_sql <<- 'QUERY' | grep 't' || die 'No author found 2'
+        SELECT exists(SELECT * FROM books WHERE author = 'Charles Stross');
+      QUERY
+    '';
+  };
+
+  mkTest = start: makeTest rec {
+    name = "postgresql-upgrade-${start.psqlSchema}-to-${end.value.psqlSchema}";
+
+    meta.maintainers = [ lib.maintainers.jsoo1 ];
+
+    nodes = {
+      start = {
+        services.postgresql = {
+          enable = true;
+
+          package = start;
+
+          dataDir = "/var/lib/postgresql/${start.psqlSchema}";
+
+          ensureDatabases = [ "testdb" ];
+        };
+      };
+      end = {
+        services.postgresql = {
+          enable = true;
+
+          package = end.value;
+
+          dataDir = "/var/lib/postgresql/${end.value.psqlSchema}";
+
+          upgradeFrom.package = start;
+
+          upgradeFrom.settings = {
+            link = true;
+            # Test listOf settings
+            old-options = lib.cli.toGNUCommandLine { } {
+              d = 3;
+            };
+            new-options = lib.cli.toGNUCommandLine { } {
+              d = 3;
+            };
+          };
+
+          analyzeAfterUpgrade = true;
+        };
+
+        # We want the service to start after the data directory has been copied.
+        systemd.services.postgresql.wantedBy = lib.mkForce [ ];
+      };
+    };
+
+    testScript = ''
+      import os
+      import tempfile
+
+      with tempfile.TemporaryDirectory(dir=os.getenv("out")) as tmp:
+          start.wait_for_unit("postgresql.service")
+          start.succeed("${mkInsert start}/bin/insert")
+          start.succeed("systemctl stop postgresql.service")
+          start.copy_from_vm(
+            source="${nodes.start.services.postgresql.dataDir}",
+            target_dir=tmp,
+          )
+
+          end.copy_from_host(
+              source=tmp,
+              target="${builtins.dirOf nodes.end.services.postgresql.dataDir}",
+          )
+          end.succeed("systemctl start postgresql.service")
+          end.succeed("${verify}/bin/verify")
+
+          end.succeed("systemctl restart postgresql.service")
+          end.succeed("${verify}/bin/verify")
+    '';
+  };
+in
+lib.mapAttrs (_: pkg: mkTest pkg) startPackages
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 307c9f5f4e32..c5d279e41b06 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -249,6 +249,7 @@ let
 
       tests = {
         postgresql = nixosTests.postgresql-wal-receiver.${thisAttr};
+        upgrade = nixosTests.postgresql-upgrade.${thisAttr};
       } // lib.optionalAttrs jitSupport {
         postgresql-jit = nixosTests.postgresql-jit.${thisAttr};
       };
