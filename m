From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixos/postgresql: clean up ensure database and user code
Date: Mon, 18 Sep 2023 20:04:40 +0000
Message-ID: <255961.patch.54da3498dbac@nixpkgs.nixlore.dev>
In-Reply-To: <255961@nixpkgs.nixlore.dev>
References: <255961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255961/commits/54da3498dbacdf957ed0a5ae42a6e0202ea1a255
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reorganizes the ensure code generation to make the code a bit
less dense and also do general cleanups.

Most importantly, the order is changed to first create users, then
databases, and finally clauses and grants. This allows the database
creation to refer to new users as owners.

Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../modules/services/databases/postgresql.nix | 70 +++++++++++--------
 1 file changed, 39 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 839174d4303e..b856e912bb3a 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -619,7 +619,7 @@ in
             addS = n: p: optional (p != null) "${n} '${p}'";
             addL = n: p: optional (p != null) "${n} ${toString p}";
           in
-            escapeShellArg (concatStringsSep " " (
+            concatStringsSep " " (
               [ "CREATE DATABASE \"${ps.name}\"" ]
               ++ addS "OWNER" ps.owner
               ++ addS "TEMPLATE" ps.template
@@ -628,7 +628,43 @@ in
               ++ addS "LC_CTYPE" ps.lcCtype
               ++ addL "ALLOW_CONNECTIONS" ps.allowConnections
               ++ addL "CONNECTION LIMIT" ps.connectionLimit
-              ++ addL "IS_TEMPLATE" ps.isTemplate));
+              ++ addL "IS_TEMPLATE" ps.isTemplate);
+
+          # Run a single SQL command.
+          psqlCmd = cmd: "$PSQL -tA <<< ${escapeShellArg cmd}";
+
+          ensureDatabases = map (database: ''
+              ${psqlCmd "SELECT 1 FROM pg_database WHERE datname = '${database.name}'"} \
+                | grep -q 1 \
+                || ${psqlCmd (createDatabase database)}
+            '') cfg.ensureDatabases;
+
+          ensureUsers = map (user: ''
+              ${psqlCmd "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'"} \
+                | grep -q 1 \
+                || ${psqlCmd "CREATE USER \"${user.name}\""}
+            '') cfg.ensureUsers;
+
+          mkUserClause = clause: grant: "${optionalString (!grant) "no"}${clause}";
+
+          ensureUserClauses = map (user: let
+              filteredClauses = filterAttrs (_: v: v != null) user.ensureClauses;
+              clauses = mapAttrsToList mkUserClause filteredClauses;
+            in ''
+              ${psqlCmd "ALTER ROLE \"${user.name}\" ${concatStringsSep " " clauses}" []}
+            '') cfg.ensureUsers;
+
+          ensureUserGrant = user: mapAttrsToList (database: permission: ''
+              ${psqlCmd "GRANT ${permission} ON ${database} TO \"${user.name}\""}
+            '') user.ensurePermissions;
+
+          ensureUserGrants = concatMap ensureUserGrant cfg.ensureUsers;
+
+          # Makes sure the specified users and databases are available. Note, we
+          # first create the users then the databases to be able to set the
+          # database owner to the newly created user. Finally we set user clauses
+          # and grants so that we can refer to both newly created users and databases.
+          ensures = concatStrings (ensureUsers ++ ensureDatabases ++ ensureUserClauses ++ ensureUserGrants);
         in
           ''
             PSQL="psql --port=${toString cfg.port}"
@@ -644,35 +680,7 @@ in
               ''}
               rm -f "${cfg.dataDir}/.first_startup"
             fi
-          '' + optionalString (cfg.ensureDatabases != []) ''
-            ${concatMapStrings (database: ''
-              $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database.name}'" | grep -q 1 || $PSQL -tAc ${createDatabase database}
-            '') cfg.ensureDatabases}
-          '' + ''
-            ${
-              concatMapStrings
-              (user:
-                let
-                  userPermissions = concatStringsSep "\n"
-                    (mapAttrsToList
-                      (database: permission: ''$PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"' '')
-                      user.ensurePermissions
-                    );
-
-                  filteredClauses = filterAttrs (name: value: value != null) user.ensureClauses;
-
-                  clauseSqlStatements = attrValues (mapAttrs (n: v: if v then n else "no${n}") filteredClauses);
-
-                  userClauses = ''$PSQL -tAc 'ALTER ROLE "${user.name}" ${concatStringsSep " " clauseSqlStatements}' '';
-                in ''
-                  $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
-                  ${userPermissions}
-                  ${userClauses}
-                ''
-              )
-              cfg.ensureUsers
-            }
-          '';
+          '' + ensures;
 
         serviceConfig = mkMerge [
           { ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
