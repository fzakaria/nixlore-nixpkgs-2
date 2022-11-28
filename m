From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] postgresql: make ensureDatabases more complete
Date: Mon, 28 Nov 2022 16:43:50 +0000
Message-ID: <203474.patch.baed8611f015@nixpkgs.nixlore.dev>
In-Reply-To: <203474@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474/commits/baed8611f0155c51472ac1f6801be93229ccaeed
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, this commit makes it possible to set various database
parameters beside just the name.
---
 .../modules/services/databases/postgresql.nix | 102 +++++++++++++++++-
 1 file changed, 99 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index e84116635a37..fa3bef618caa 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -123,7 +123,88 @@ in
       };
 
       ensureDatabases = mkOption {
-        type = types.listOf types.str;
+        type = let
+          databaseType = types.submodule {
+            options = {
+              name = mkOption {
+                type = types.str;
+                description = lib.mdDoc ''
+                  Name of the database to ensure.
+                '';
+              };
+
+              owner = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "db_user";
+                description = lib.mdDoc ''
+                  Name of the user that should own the new database.
+                '';
+              };
+
+              template = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "template0";
+                description = lib.mdDoc ''
+                  Name of the template to use for the new database.
+                '';
+              };
+
+              encoding = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "UTF8";
+                description = lib.mdDoc ''
+                  Name of the encoding to use for the new database.
+                '';
+              };
+
+              lcCollate = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "sv_SE.utf8";
+                description = lib.mdDoc ''
+                  Collation order to use for the new database.
+                '';
+              };
+
+              lcCtype = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "sv_SE.utf8";
+                description = lib.mdDoc ''
+                  Character classification to use for the new database.
+                '';
+              };
+
+              allowConnections = mkOption {
+                type = types.nullOr types.bool;
+                default = null;
+                description = lib.mdDoc ''
+                  Whether connections are allowed to the new database.
+                '';
+              };
+
+              connectionLimit = mkOption {
+                type = types.nullOr types.ints.unsigned;
+                default = null;
+                description = lib.mdDoc ''
+                  The number of connections that are allowed to the new
+                  database. The value `null` indicates no limit.
+                '';
+              };
+
+              isTemplate = mkOption {
+                type = types.nullOr types.bool;
+                default = null;
+                description = lib.mdDoc ''
+                  Whether this database is a template.
+                '';
+              };
+            };
+          };
+        in types.listOf (types.coercedTo types.str (n: { name = n; }) databaseType);
         default = [];
         description = lib.mdDoc ''
           Ensures that the specified databases exist.
@@ -360,7 +441,22 @@ in
           '';
 
         # Wait for PostgreSQL to be ready to accept connections.
-        postStart =
+        postStart = let
+          createDatabase = ps: let
+            addS = n: p: optional (p != null) "${n} '${p}'";
+            addL = n: p: optional (p != null) "${n} ${toString p}";
+          in
+            escapeShellArg (concatStringsSep " " (
+              [ "CREATE DATABASE \"${ps.name}\"" ]
+              ++ addS "OWNER" ps.owner
+              ++ addS "TEMPLATE" ps.template
+              ++ addS "ENCODING" ps.encoding
+              ++ addS "LC_COLLATE" ps.lcCollate
+              ++ addS "LC_CTYPE" ps.lcCtype
+              ++ addL "ALLOW_CONNECTIONS" ps.allowConnections
+              ++ addL "CONNECTION LIMIT" ps.connectionLimit
+              ++ addL "IS_TEMPLATE" ps.isTemplate));
+        in
           ''
             PSQL="psql --port=${toString cfg.port}"
 
@@ -377,7 +473,7 @@ in
             fi
           '' + optionalString (cfg.ensureDatabases != []) ''
             ${concatMapStrings (database: ''
-              $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database}'" | grep -q 1 || $PSQL -tAc 'CREATE DATABASE "${database}"'
+              $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database.name}'" | grep -q 1 || $PSQL -tAc ${createDatabase database}
             '') cfg.ensureDatabases}
           '' + ''
             ${concatMapStrings (user: ''
