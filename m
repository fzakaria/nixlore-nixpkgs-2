From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] nixos/postgresql: support setting password for ensured user
Date: Mon, 18 Sep 2023 20:04:41 +0000
Message-ID: <255961.patch.eaf9880d9fa5@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/eaf9880d9fa554bceb4b645d1342a133798313d8
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/databases/postgresql.nix | 32 +++++++++++++++----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index b856e912bb3a..158c53931d4b 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -246,6 +246,15 @@ in
               '';
             };
 
+            passwordFile = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              description = lib.mdDoc ''
+                Absolute path to file that contains the desired user password.
+                If `null` then no password is assigned to the user.
+              '';
+            };
+
             ensurePermissions = mkOption {
               type = types.attrsOf types.str;
               default = {};
@@ -630,19 +639,28 @@ in
               ++ addL "CONNECTION LIMIT" ps.connectionLimit
               ++ addL "IS_TEMPLATE" ps.isTemplate);
 
-          # Run a single SQL command.
-          psqlCmd = cmd: "$PSQL -tA <<< ${escapeShellArg cmd}";
+          # Run a single SQL command using psql with a list of additional
+          # command line options.
+          psqlCmd = cmd: args: concatStringsSep " " (
+            [ "$PSQL -tA" ]
+            ++ args
+            ++ [ "<<<" (escapeShellArg cmd)]);
 
           ensureDatabases = map (database: ''
-              ${psqlCmd "SELECT 1 FROM pg_database WHERE datname = '${database.name}'"} \
+              ${psqlCmd "SELECT 1 FROM pg_database WHERE datname = '${database.name}'" []} \
                 | grep -q 1 \
-                || ${psqlCmd (createDatabase database)}
+                || ${psqlCmd (createDatabase database) []}
             '') cfg.ensureDatabases;
 
           ensureUsers = map (user: ''
-              ${psqlCmd "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'"} \
+              ${psqlCmd "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" []} \
                 | grep -q 1 \
-                || ${psqlCmd "CREATE USER \"${user.name}\""}
+                || ${psqlCmd "CREATE USER \"${user.name}\"" []}
+            '' + optionalString (user.passwordFile != null) ''
+              ${psqlCmd "ALTER USER \"${user.name}\" PASSWORD :'passwd'"
+                [
+                  "-v" ''"passwd=$(< "${user.passwordFile}")"''
+                ]}
             '') cfg.ensureUsers;
 
           mkUserClause = clause: grant: "${optionalString (!grant) "no"}${clause}";
@@ -655,7 +673,7 @@ in
             '') cfg.ensureUsers;
 
           ensureUserGrant = user: mapAttrsToList (database: permission: ''
-              ${psqlCmd "GRANT ${permission} ON ${database} TO \"${user.name}\""}
+              ${psqlCmd "GRANT ${permission} ON ${database} TO \"${user.name}\"" []}
             '') user.ensurePermissions;
 
           ensureUserGrants = concatMap ensureUserGrant cfg.ensureUsers;
