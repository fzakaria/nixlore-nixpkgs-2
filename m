From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nixos/postgresql: add tests for ensure database and user
Date: Mon, 18 Sep 2023 20:04:43 +0000
Message-ID: <255961.patch.7e1e7510f010@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/7e1e7510f010f652c190470d0a324a6d4445293b
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/tests/all-tests.nix               |   1 +
 nixos/tests/postgresql-ensure.nix       | 124 ++++++++++++++++++++++++
 pkgs/servers/sql/postgresql/default.nix |   1 +
 3 files changed, 126 insertions(+)
 create mode 100644 nixos/tests/postgresql-ensure.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3531930d863a..64db78d9f30e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -660,6 +660,7 @@ in {
   postgis = handleTest ./postgis.nix {};
   apache_datasketches = handleTest ./apache_datasketches.nix {};
   postgresql = handleTest ./postgresql.nix {};
+  postgresql-ensure = handleTest ./postgresql-ensure.nix {};
   postgresql-jit = handleTest ./postgresql-jit.nix {};
   postgresql-wal-receiver = handleTest ./postgresql-wal-receiver.nix {};
   powerdns = handleTest ./powerdns.nix {};
diff --git a/nixos/tests/postgresql-ensure.nix b/nixos/tests/postgresql-ensure.nix
new file mode 100644
index 000000000000..2ddae252671c
--- /dev/null
+++ b/nixos/tests/postgresql-ensure.nix
@@ -0,0 +1,124 @@
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../.. { inherit system config; }
+}:
+
+with import ../lib/testing-python.nix { inherit system pkgs; };
+with pkgs.lib;
+
+let
+  postgresql-versions = import ../../pkgs/servers/sql/postgresql pkgs;
+
+  make-postgresql-test = postgresql-name: postgresql-package: makeTest {
+    name = "${postgresql-name}-ensure";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ Scrumplex ];
+    };
+
+    nodes.machine = { ... }:
+      {
+        services.postgresql = {
+          enable = true;
+          package = postgresql-package;
+
+          # needed to test password authentication
+          enableTCPIP = true;
+
+          initialScript = pkgs.writeText "init.sql" ''
+            CREATE DATABASE cool_template IS_TEMPLATE = true;
+
+            \connect cool_template;
+
+            CREATE TABLE cool_distros (name character varying(150) NOT NULL);
+            INSERT INTO cool_distros VALUES ('NixOS')
+          '';
+
+          ensureUsers = [
+            {
+              name = "landlord";
+            }
+
+            {
+              name = "verysecure";
+              passwordFile = pkgs.writeText "super-secret-password" "hunter2";
+              ensurePermissions = {
+                "DATABASE postgres" = "ALL PRIVILEGES";
+              };
+            }
+          ];
+
+          # TODO: Test connection limit
+          ensureDatabases = [
+            "old"
+            {
+              name = "owneddb";
+              owner = "landlord";
+            }
+            {
+              name = "verysecure";
+              owner = "verysecure";
+              allowConnections = false;
+            }
+            {
+              name = "linux";
+              template = "cool_template";
+            }
+            {
+              name = "i18n";
+              template = "template0";
+              encoding = "UTF8";
+              lcCollate = "C.utf8";
+              lcCtype = "C.utf8";
+            }
+          ];
+        };
+      };
+
+    testScript = ''
+      def check_count(statement, lines, database="postgres"):
+          return 'test $(sudo -u postgres psql {} -tAc "{}"|wc -l) -eq {}'.format(
+              database, statement, lines
+          )
+
+      def db_exists(db_name):
+          return check_count(f"SELECT * FROM pg_database WHERE datname = '{db_name}';", 1)
+
+      def user_exists(user_name):
+          return check_count(f"SELECT * FROM pg_user WHERE usename = '{user_name}';", 1)
+
+      machine.start()
+      machine.wait_for_unit("postgresql")
+
+      with subtest("old database exists"):
+          machine.succeed(db_exists("old"))
+
+      with subtest("landlord is owner of owneddb"):
+          machine.succeed(db_exists("owneddb"))
+
+          machine.succeed(user_exists("landlord"))
+
+          machine.succeed(check_count("SELECT * FROM pg_database WHERE datname = 'owneddb' AND pg_catalog.pg_get_userbyid(datdba) = 'landlord';", 1))
+
+      with subtest("user with password works"):
+          machine.succeed("env PGPASSWORD=hunter2 psql -h localhost postgres verysecure -tAc 'BEGIN;COMMIT;'")
+
+      with subtest("try database with allowConnections = false"):
+          machine.fail("env PGPASSWORD=hunter2 psql -h localhost verysecure verysecure -tAc 'BEGIN;COMMIT;'")
+
+      with subtest("check template database"):
+          machine.succeed(db_exists("linux"))
+          machine.succeed(check_count("SELECT * FROM cool_distros WHERE name = 'NixOS';", 1, "linux"))
+
+      with subtest("check international database"):
+          machine.succeed(db_exists("i18n"))
+          machine.succeed(check_count("SELECT * FROM pg_database WHERE datname = 'i18n' AND pg_encoding_to_char(encoding) = 'UTF8';", 1))
+          machine.succeed(check_count("SELECT * FROM pg_database WHERE datname = 'i18n' AND datcollate = 'C.utf8';", 1))
+          machine.succeed(check_count("SELECT * FROM pg_database WHERE datname = 'i18n' AND datctype = 'C.utf8';", 1))
+
+      machine.shutdown()
+    '';
+
+  };
+in
+mapAttrs' (name: package: { inherit name; value = make-postgresql-test name package; }) postgresql-versions
+
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 6bf881d52815..ccaee8924945 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -284,6 +284,7 @@ let
 
       tests = {
         postgresql = nixosTests.postgresql-wal-receiver.${thisAttr};
+        postgresql-ensure = nixosTests.postgresql-ensure.${thisAttr};
         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       } // lib.optionalAttrs jitSupport {
         postgresql-jit = nixosTests.postgresql-jit.${thisAttr};
