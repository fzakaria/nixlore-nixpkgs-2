From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/33] nixos/postgresql.nix: Split module, create container, test it
Date: Fri, 03 Dec 2021 16:06:57 +0000
Message-ID: <148456.patch.d9e94baeec65@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/d9e94baeec65057cb67d8ee023490a042dd8ce82
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../databases/postgresql-container.nix        |  32 ++++
 .../services/databases/postgresql-systemd.nix |  56 ++++++
 .../modules/services/databases/postgresql.nix | 166 ++++++++----------
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/postgresql-container.nix          |  79 +++++++++
 6 files changed, 238 insertions(+), 97 deletions(-)
 create mode 100644 nixos/modules/services/databases/postgresql-container.nix
 create mode 100644 nixos/modules/services/databases/postgresql-systemd.nix
 create mode 100644 nixos/tests/postgresql-container.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0c1b9cdaaadc..50ab06af3193 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -344,6 +344,7 @@
   ./services/databases/opentsdb.nix
   ./services/databases/pgmanage.nix
   ./services/databases/postgresql.nix
+  ./services/databases/postgresql-systemd.nix
   ./services/databases/redis.nix
   ./services/databases/riak.nix
   ./services/databases/victoriametrics.nix
diff --git a/nixos/modules/services/databases/postgresql-container.nix b/nixos/modules/services/databases/postgresql-container.nix
new file mode 100644
index 000000000000..664ce2c5fdde
--- /dev/null
+++ b/nixos/modules/services/databases/postgresql-container.nix
@@ -0,0 +1,32 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.postgresql;
+
+  cmd = pkgs.writeScriptBin "postgresql-cmd" ''
+    #!${pkgs.runtimeShell}
+    set -eux
+    ${cfg.preStartCommands}
+    (export MAINPID=1; ${cfg.postStartCommands}) &
+    exec postgres
+  '';
+in
+
+{
+  imports = [
+    ./postgresql.nix
+    ../../config/environment-variables.nix
+    ../../config/binsh.nix
+  ];
+  config = {
+    environment.variables.PGDATA = cfg.dataDir;
+    environment.systemPackages = [
+      cfg.postgresqlWithExtraPlugins
+      pkgs.busybox
+      cmd
+    ];
+    services.postgresql.enable = true;
+    services.postgresql.enableTCPIP = true;
+  };
+}
diff --git a/nixos/modules/services/databases/postgresql-systemd.nix b/nixos/modules/services/databases/postgresql-systemd.nix
new file mode 100644
index 000000000000..5d0d675e9439
--- /dev/null
+++ b/nixos/modules/services/databases/postgresql-systemd.nix
@@ -0,0 +1,56 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.postgresql;
+
+  groupAccessAvailable = versionAtLeast cfg.package.version "11.0";
+
+in
+{
+  config = mkIf cfg.enable {
+    systemd.services.postgresql =
+      { description = "PostgreSQL Server";
+
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+
+        environment.PGDATA = cfg.dataDir;
+
+        path = [ cfg.postgresqlWithExtraPlugins ];
+
+        preStart = cfg.preStartCommands;
+
+        # Wait for PostgreSQL to be ready to accept connections.
+        postStart = cfg.postStartCommands;
+
+        serviceConfig = mkMerge [
+          { ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+            User = "postgres";
+            Group = "postgres";
+            RuntimeDirectory = "postgresql";
+            Type = if versionAtLeast cfg.package.version "9.6"
+                   then "notify"
+                   else "simple";
+
+            # Shut down Postgres using SIGINT ("Fast Shutdown mode").  See
+            # http://www.postgresql.org/docs/current/static/server-shutdown.html
+            KillSignal = "SIGINT";
+            KillMode = "mixed";
+
+            # Give Postgres a decent amount of time to clean up after
+            # receiving systemd's SIGINT.
+            TimeoutSec = 120;
+
+            ExecStart = "${cfg.postgresqlWithExtraPlugins}/bin/postgres";
+          }
+          (mkIf (cfg.dataDir == "/var/lib/postgresql/${cfg.package.psqlSchema}") {
+            StateDirectory = "postgresql postgresql/${cfg.package.psqlSchema}";
+            StateDirectoryMode = if groupAccessAvailable then "0750" else "0700";
+          })
+        ];
+
+        unitConfig.RequiresMountsFor = "${cfg.dataDir}";
+      };
+  };
+}
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 2919022496a3..6b282dd6042d 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -6,11 +6,6 @@ let
 
   cfg = config.services.postgresql;
 
-  postgresql =
-    if cfg.extraPlugins == []
-      then cfg.package
-      else cfg.package.withPackages (_: cfg.extraPlugins);
-
   toStr = value:
     if true == value then "yes"
     else if false == value then "no"
@@ -25,13 +20,12 @@ let
     touch $out
   '';
 
-  groupAccessAvailable = versionAtLeast postgresql.version "11.0";
-
 in
 
 {
   imports = [
     (mkRemovedOptionModule [ "services" "postgresql" "extraConfig" ] "Use services.postgresql.settings instead.")
+    ../../misc/meta.nix
   ];
 
   ###### interface
@@ -42,6 +36,72 @@ in
 
       enable = mkEnableOption "PostgreSQL Server";
 
+      preStartCommands = mkOption {
+        description = ''
+          The init-agnostic script to run before postgresql starts.
+        '';
+        internal = true;
+        default = ''
+          if ! test -e ${cfg.dataDir}/PG_VERSION; then
+            # Cleanup the data directory.
+            rm -f ${cfg.dataDir}/*.conf
+
+            # Initialise the database.
+            initdb -U ${cfg.superUser} ${concatStringsSep " " cfg.initdbArgs}
+
+            # See postStart!
+            touch "${cfg.dataDir}/.first_startup"
+          fi
+
+          ln -sfn "${configFile}/postgresql.conf" "${cfg.dataDir}/postgresql.conf"
+          ${optionalString (cfg.recoveryConfig != null) ''
+            ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
+              "${cfg.dataDir}/recovery.conf"
+          ''}
+        '';
+      };
+
+      postStartCommands = mkOption {
+        description = ''
+          The init-agnostic script to run after postgresql starts.
+        '';
+        internal = true;
+        default = ''
+          PSQL="psql --port=${toString cfg.port}"
+
+          while ! $PSQL -d postgres -c "" 2> /dev/null; do
+              if ! kill -0 "$MAINPID"; then exit 1; fi
+              sleep 0.1
+          done
+
+          if test -e "${cfg.dataDir}/.first_startup"; then
+            ${optionalString (cfg.initialScript != null) ''
+              $PSQL -f "${cfg.initialScript}" -d postgres
+            ''}
+            rm -f "${cfg.dataDir}/.first_startup"
+          fi
+        '' + optionalString (cfg.ensureDatabases != []) ''
+          ${concatMapStrings (database: ''
+            $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
+          '') cfg.ensureDatabases}
+        '' + ''
+          ${concatMapStrings (user: ''
+            $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
+            ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
+              $PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"'
+            '') user.ensurePermissions)}
+          '') cfg.ensureUsers}
+        '';
+      };
+
+      postgresqlWithExtraPlugins = mkOption {
+        internal = true;
+        default =
+          if cfg.extraPlugins == []
+            then cfg.package
+            else cfg.package.withPackages (_: cfg.extraPlugins);
+      };
+
       package = mkOption {
         type = types.package;
         example = literalExpression "pkgs.postgresql_11";
@@ -321,101 +381,13 @@ in
 
     users.groups.postgres.gid = config.ids.gids.postgres;
 
-    environment.systemPackages = [ postgresql ];
+    environment.systemPackages = [ cfg.postgresqlWithExtraPlugins ];
 
     environment.pathsToLink = [
      "/share/postgresql"
     ];
 
-    system.extraDependencies = lib.optional (cfg.checkConfig && pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) configFileCheck;
-
-    systemd.services.postgresql =
-      { description = "PostgreSQL Server";
-
-        wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
-
-        environment.PGDATA = cfg.dataDir;
-
-        path = [ postgresql ];
-
-        preStart =
-          ''
-            if ! test -e ${cfg.dataDir}/PG_VERSION; then
-              # Cleanup the data directory.
-              rm -f ${cfg.dataDir}/*.conf
-
-              # Initialise the database.
-              initdb -U ${cfg.superUser} ${concatStringsSep " " cfg.initdbArgs}
-
-              # See postStart!
-              touch "${cfg.dataDir}/.first_startup"
-            fi
-
-            ln -sfn "${configFile}/postgresql.conf" "${cfg.dataDir}/postgresql.conf"
-            ${optionalString (cfg.recoveryConfig != null) ''
-              ln -sfn "${pkgs.writeText "recovery.conf" cfg.recoveryConfig}" \
-                "${cfg.dataDir}/recovery.conf"
-            ''}
-          '';
-
-        # Wait for PostgreSQL to be ready to accept connections.
-        postStart =
-          ''
-            PSQL="psql --port=${toString cfg.port}"
-
-            while ! $PSQL -d postgres -c "" 2> /dev/null; do
-                if ! kill -0 "$MAINPID"; then exit 1; fi
-                sleep 0.1
-            done
-
-            if test -e "${cfg.dataDir}/.first_startup"; then
-              ${optionalString (cfg.initialScript != null) ''
-                $PSQL -f "${cfg.initialScript}" -d postgres
-              ''}
-              rm -f "${cfg.dataDir}/.first_startup"
-            fi
-          '' + optionalString (cfg.ensureDatabases != []) ''
-            ${concatMapStrings (database: ''
-              $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
-            '') cfg.ensureDatabases}
-          '' + ''
-            ${concatMapStrings (user: ''
-              $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
-              ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
-                $PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"'
-              '') user.ensurePermissions)}
-            '') cfg.ensureUsers}
-          '';
-
-        serviceConfig = mkMerge [
-          { ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-            User = "postgres";
-            Group = "postgres";
-            RuntimeDirectory = "postgresql";
-            Type = if versionAtLeast cfg.package.version "9.6"
-                   then "notify"
-                   else "simple";
-
-            # Shut down Postgres using SIGINT ("Fast Shutdown mode").  See
-            # http://www.postgresql.org/docs/current/static/server-shutdown.html
-            KillSignal = "SIGINT";
-            KillMode = "mixed";
-
-            # Give Postgres a decent amount of time to clean up after
-            # receiving systemd's SIGINT.
-            TimeoutSec = 120;
-
-            ExecStart = "${postgresql}/bin/postgres";
-          }
-          (mkIf (cfg.dataDir == "/var/lib/postgresql/${cfg.package.psqlSchema}") {
-            StateDirectory = "postgresql postgresql/${cfg.package.psqlSchema}";
-            StateDirectoryMode = if groupAccessAvailable then "0750" else "0700";
-          })
-        ];
-
-        unitConfig.RequiresMountsFor = "${cfg.dataDir}";
-      };
+    system.checks = lib.optional (cfg.checkConfig && pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) configFileCheck;
 
   };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0acaffe5ab48..b3611fc39cfd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -381,6 +381,7 @@ in
   postgis = handleTest ./postgis.nix {};
   postgresql = handleTest ./postgresql.nix {};
   postgresql-wal-receiver = handleTest ./postgresql-wal-receiver.nix {};
+  postgresql-container = handleTest ./postgresql-container.nix {};
   powerdns = handleTest ./powerdns.nix {};
   power-profiles-daemon = handleTest ./power-profiles-daemon.nix {};
   pppd = handleTest ./pppd.nix {};
diff --git a/nixos/tests/postgresql-container.nix b/nixos/tests/postgresql-container.nix
new file mode 100644
index 000000000000..4d978a54149d
--- /dev/null
+++ b/nixos/tests/postgresql-container.nix
@@ -0,0 +1,79 @@
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../.. { inherit system config; }
+}:
+
+with import ../lib/testing-python.nix { inherit system pkgs; };
+with pkgs.lib;
+
+let
+  test-sql = pkgs.writeText "postgresql-test" ''
+    CREATE EXTENSION pgcrypto; -- just to check if lib loading works
+    CREATE TABLE sth (
+      id int
+    );
+    INSERT INTO sth (id) VALUES (1);
+    INSERT INTO sth (id) VALUES (1);
+    INSERT INTO sth (id) VALUES (1);
+    INSERT INTO sth (id) VALUES (1);
+    INSERT INTO sth (id) VALUES (1);
+    CREATE TABLE xmltest ( doc xml );
+    INSERT INTO xmltest (doc) VALUES ('<test>ok</test>'); -- check if libxml2 enabled
+  '';
+
+in makeTest {
+    name = "postgresql-container";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ roberth ];
+    };
+
+    machine = {...}:
+      {
+        virtualisation.docker = {
+          enable = true;
+        };
+        virtualisation.memorySize = 4096;
+        virtualisation.diskSize = 4096;
+        environment.systemPackages = [
+          # add postgresql for its client; psql
+          pkgs.postgresql
+        ];
+      };
+
+    testScript = ''
+      def check_count(statement, lines):
+          return 'test $(psql --host=127.0.0.1 --username=postgres postgres -tAc "{}"|wc -l) -eq {}'.format(
+              statement, lines
+          )
+
+
+      machine.start()
+      machine.wait_for_unit("docker.socket")
+      machine.succeed("${pkgs.dockerTools.examples.postgresql} | docker load")
+      machine.succeed("docker run -d -p5432:5432 --name pg --restart=always --stop-signal SIGINT nixpkgs-postgresql")
+      machine.succeed("docker logs --tail 1000 -f pg >&2 &")
+
+      with subtest("Postgresql comes up"):
+          machine.wait_until_succeeds(
+              "cat ${test-sql} | psql --host=127.0.0.1 --username=postgres"
+          )
+
+      with subtest("Postgresql survives restart"):
+          machine.shutdown()
+          import time
+          time.sleep(2)
+          machine.start()
+          machine.wait_until_succeeds("""
+              echo 'SELECT 1;' | psql --host=127.0.0.1 --username=postgres
+          """)
+
+      machine.fail(check_count("SELECT * FROM sth;", 3))
+      machine.succeed(check_count("SELECT * FROM sth;", 5))
+      machine.fail(check_count("SELECT * FROM sth;", 4))
+      machine.succeed(check_count("SELECT xpath('/test/text()', doc) FROM xmltest;", 1))
+
+      machine.shutdown()
+    '';
+
+  }
+
