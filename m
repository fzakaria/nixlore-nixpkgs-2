From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nextcloud: back up and gate upgrades through `systemd.stateMigrations`
Date: Mon, 07 Dec 2026 22:23:03 +0000
Message-ID: <598978.patch.b3ae5ae8a322@nixpkgs.nixlore.dev>
In-Reply-To: <598978@nixpkgs.nixlore.dev>
References: <598978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598978/commits/b3ae5ae8a322e90342db0da4ce9771ad059b140e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.stateMigrations.nextcloud.enable` backs up the database and
`config.php` for Nextcloud's (existing) upgrade migrations.
Refuses downgrades and major version skips.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/doc/manual/redirects.json               |   3 +
 nixos/modules/services/web-apps/nextcloud.md  |  24 ++++
 nixos/modules/services/web-apps/nextcloud.nix | 100 +++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/nextcloud/state-migrations.nix    | 104 ++++++++++++++++++
 5 files changed, 232 insertions(+)
 create mode 100644 nixos/tests/nextcloud/state-migrations.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..460a2a23a36d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1088,6 +1088,9 @@
   "module-services-nextcloud-occ": [
     "index.html#module-services-nextcloud-occ"
   ],
+  "module-services-nextcloud-state-migrations": [
+    "index.html#module-services-nextcloud-state-migrations"
+  ],
   "installing-apps-php-extensions-nextcloud": [
     "index.html#installing-apps-php-extensions-nextcloud"
   ],
diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index e21be7a03b77..ccd72ae962c2 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -97,6 +97,30 @@ or the systemd configuration from `nextcloud-setup.service` (recommended):
 Please note that the options required are subject to change. Please make sure to read the
 release notes when upgrading.
 
+## Upgrades and backups {#module-services-nextcloud-state-migrations}
+
+The module declares the state migration
+{option}`systemd.stateMigrations.nextcloud`. To enable it, set:
+
+```nix
+{ systemd.stateMigrations.nextcloud.enable = true; }
+```
+
+When [](#opt-services.nextcloud.package) updates,
+`nextcloud-migrate-pre.service` then:
+
+  - refuses an upgrade that skips a major version,
+  - writes a backup of the database and of `config.php` to
+    `/var/lib/nextcloud/backups/upgrade-<version>`,
+  - runs `nextcloud-occ upgrade`.
+
+When the unit refuses or fails, the Nextcloud units do not start. When
+`/var/lib/nextcloud/.nixos-state-migration` does not have the state version yet,
+it reads the version from `config.php`.
+
+When the migration is disabled, `nextcloud-setup.service` runs
+`nextcloud-occ upgrade` without a backup or these checks.
+
 ## Common problems {#module-services-nextcloud-pitfalls-during-upgrade}
 
   - **General notes.**
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 7b062969b05d..12720a9c38a6 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1386,6 +1386,106 @@ in
 
         services.nextcloud.finalPackage = webroot;
 
+        # Upgrades `config.php` and the db, backing them up beforehand. Max one
+        # major version at a time. Opt in using
+        # `systemd.stateMigrations.nextcloud.enable = true;`.
+        # Otherwise, Nextcloud just triggers the upgrades without backups.
+        systemd.stateMigrations.nextcloud =
+          let
+            c = cfg.config;
+            dbFile = "${datadir}/data/${c.dbname}.db";
+            # The database connection from `config.dbhost`: either a host,
+            # `host:port`, a socket path or a `host:socket` path.
+            connect = {
+              pgsql = ''
+                dbhost=${lib.escapeShellArg c.dbhost}
+                case "$dbhost" in
+                  /*) PGHOST="$dbhost" ;;
+                  *:*) PGHOST="''${dbhost%%:*}"; PGPORT="''${dbhost##*:}"; export PGPORT ;;
+                  *) PGHOST="$dbhost" ;;
+                esac
+                export PGHOST
+                export PGUSER=${lib.escapeShellArg c.dbuser}
+                export PGDATABASE=${lib.escapeShellArg c.dbname}
+                ${lib.optionalString (c.dbpassFile != null) ''
+                  PGPASSWORD="$(<"$CREDENTIALS_DIRECTORY/dbpass")"
+                  export PGPASSWORD
+                ''}
+              '';
+              mysql = ''
+                dbhost=${lib.escapeShellArg c.dbhost}
+                mysqlArgs=(--user=${lib.escapeShellArg c.dbuser})
+                case "$dbhost" in
+                  *:/*) mysqlArgs+=(--socket="''${dbhost#*:}") ;;
+                  *:*) mysqlArgs+=(--host="''${dbhost%%:*}" --port="''${dbhost##*:}") ;;
+                  *) mysqlArgs+=(--host="$dbhost") ;;
+                esac
+                ${lib.optionalString (c.dbpassFile != null) ''
+                  MYSQL_PWD="$(<"$CREDENTIALS_DIRECTORY/dbpass")"
+                  export MYSQL_PWD
+                ''}
+              '';
+              sqlite = "";
+            };
+            backupDb = {
+              pgsql = ''pg_dump --format=custom --file="$BACKUP/database.dump"'';
+              mysql = ''
+                mysqldump "''${mysqlArgs[@]}" --single-transaction --add-drop-database \
+                  --databases ${lib.escapeShellArg c.dbname} >"$BACKUP/database.sql"
+              '';
+              sqlite = ''cp -p ${lib.escapeShellArg dbFile} "$BACKUP/database.db"'';
+            };
+          in
+          {
+            version = cfg.package.version;
+            stateFile = "${cfg.home}/.nixos-state-migration";
+            maxSkip = "major";
+            before = [
+              "nextcloud-setup.service"
+              "nextcloud-cron.service"
+              "nextcloud-update-db.service"
+              "phpfpm-nextcloud.service"
+            ]
+            ++ lib.optional cfg.autoUpdateApps.enable "nextcloud-update-plugins.service";
+            after = lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.target";
+            requires = lib.optional mysqlLocal "mysql.service" ++ lib.optional pgsqlLocal "postgresql.target";
+
+            # `nextcloud-setup` installs when `config.php` is missing
+            freshInstallTest = "[ ! -s ${lib.escapeShellArg "${datadir}/config/config.php"} ]";
+            # nextcloud versions have four fields, like `32.0.1.2`; the package version has three
+            installedVersion = ''
+              ${lib.getExe phpPackage} -r '
+                include $argv[1];
+                echo implode(".", array_slice(explode(".", $CONFIG["version"] ?? ""), 0, 3));
+              ' ${lib.escapeShellArg "${datadir}/config/config.php"}
+            '';
+            onUpgrade = "nextcloud-occ upgrade";
+
+            # `config.php` holds the instance's secrets
+            backupDir = "${cfg.home}/backups";
+            backup = ''
+              umask 077
+              ${connect.${c.dbtype}}
+              ${backupDb.${c.dbtype}}
+              cp ${lib.escapeShellArg "${datadir}/config/config.php"} "$BACKUP/config.php"
+            '';
+
+            path = [
+              occ
+            ]
+            ++ lib.optional (c.dbtype == "pgsql") (
+              if pgsqlLocal then config.services.postgresql.package else pkgs.postgresql
+            )
+            ++ lib.optional (c.dbtype == "mysql") (
+              if mysqlLocal then config.services.mysql.package else pkgs.mariadb
+            );
+            serviceConfig = {
+              User = "nextcloud";
+              Group = "nextcloud";
+              LoadCredential = runtimeSystemdCredentials;
+            };
+          };
+
         systemd.services = {
           nextcloud-setup =
             let
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a47668016fc5..fc3ad8153b09 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1263,6 +1263,7 @@ in
   # TODO: put in networking.nix after the test becomes more complete
   networkingProxy = runTest ./networking-proxy.nix;
   nextcloud = import ./nextcloud { inherit runTest lib; };
+  nextcloud-state-migrations = runTest ./nextcloud/state-migrations.nix;
   nextflow = runTestOn [ "x86_64-linux" ] ./nextflow.nix;
   nextjs-ollama-llm-ui = runTest ./web-apps/nextjs-ollama-llm-ui.nix;
   nexus = runTest ./nexus.nix;
diff --git a/nixos/tests/nextcloud/state-migrations.nix b/nixos/tests/nextcloud/state-migrations.nix
new file mode 100644
index 000000000000..47c7f275a2c1
--- /dev/null
+++ b/nixos/tests/nextcloud/state-migrations.nix
@@ -0,0 +1,104 @@
+# Nextcloud state migrations: when enabled, backs up data before upgrades.
+{ lib, pkgs, ... }:
+let
+  adminpass = "+CVpTwaOEktxsFc6";
+  old = pkgs.nextcloud33;
+  new = pkgs.nextcloud34;
+  skip = pkgs.nextcloud35;
+in
+{
+  name = "nextcloud-state-migrations";
+  meta.maintainers = lib.teams.nextcloud.members;
+
+  nodes.machine = {
+    virtualisation.memorySize = 2048;
+    environment.systemPackages = [
+      pkgs.curl
+      pkgs.jq
+    ];
+    services.nextcloud = {
+      enable = true;
+      hostName = "localhost";
+      package = old;
+      database.createLocally = true;
+      config.dbtype = "pgsql";
+    };
+
+    specialisation = {
+      new.configuration = {
+        services.nextcloud.package = lib.mkForce new;
+        systemd.stateMigrations.nextcloud.enable = true;
+      };
+      skip.configuration = {
+        services.nextcloud.package = lib.mkForce skip;
+        systemd.stateMigrations.nextcloud.enable = true;
+      };
+    };
+  };
+
+  testScript = ''
+    PRE = "nextcloud-migrate-pre.service"
+    BASE = "/run/booted-system"
+    STAMP = "/var/lib/nextcloud/.nixos-state-migration"
+
+
+    def switch(name: str | None) -> int:
+        top = BASE if name is None else f"{BASE}/specialisation/{name}"
+        status, out = machine.execute(f"{top}/bin/switch-to-configuration test")
+        print(out)
+        return status
+
+
+    def installed() -> str:
+        return machine.succeed(
+            "nextcloud-occ status --output=json | jq -r .versionstring"
+        ).strip()
+
+
+    def check_sample() -> None:
+        machine.succeed(
+            "curl -fsS -u root:${adminpass} "
+            "http://localhost/remote.php/dav/files/root/sample.txt | grep -qx hi"
+        )
+
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("phpfpm-nextcloud.service")
+    machine.succeed(
+        "NC_PASS=${adminpass} nextcloud-occ user:add root --password-from-env"
+    )
+    machine.succeed(
+        "echo hi > /tmp/sample.txt",
+        "curl -fsS -u root:${adminpass} -T /tmp/sample.txt "
+        "http://localhost/remote.php/dav/files/root/sample.txt",
+    )
+    check_sample()
+    t.assertEqual(installed(), "${old.version}")
+
+    with subtest("the migration is disabled by default"):
+        machine.fail(f"systemctl cat {PRE}")
+        machine.fail(f"test -e {STAMP}")
+
+    with subtest("a skipped major version is refused"):
+        t.assertNotEqual(switch("skip"), 0)
+        machine.succeed(f"journalctl -u {PRE} | grep -q 'found version ${old.version}$'")
+        machine.succeed(f"journalctl -u {PRE} | grep -q 'major release series is skipped'")
+        machine.fail(f"test -e {STAMP}")
+        machine.fail("systemctl is-active phpfpm-nextcloud.service")
+        t.assertEqual(switch(None), 0)
+        t.assertEqual(installed(), "${old.version}")
+        check_sample()
+
+    with subtest("one major version upgrades after a backup"):
+        t.assertEqual(switch("new"), 0)
+        machine.wait_for_unit("phpfpm-nextcloud.service")
+        t.assertEqual(installed(), "${new.version}")
+        machine.succeed(
+            "test -s /var/lib/nextcloud/backups/upgrade-${new.version}/database.dump",
+            "test -s /var/lib/nextcloud/backups/upgrade-${new.version}/config.php",
+            "test \"$(stat -c %a /var/lib/nextcloud/backups/upgrade-${new.version}/config.php)\" = 600",
+            f"grep -qx 'previous=${old.version}' {STAMP}",
+        )
+        check_sample()
+  '';
+}
