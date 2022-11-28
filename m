From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] postgresql: clean up ensure database and user code
Date: Mon, 28 Nov 2022 16:43:51 +0000
Message-ID: <203474.patch.3426ba0c850e@nixpkgs.nixlore.dev>
In-Reply-To: <203474@nixpkgs.nixlore.dev>
References: <203474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203474/commits/3426ba0c850e94a1987b3fe5a8949c743da117e2
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reorganizes the ensure code generation to make the code a bit
less dense and also do general cleanups.

Most importantly, the order is changed to first create users, then
databases, and finally grants. This allows the database creation to
refer to new users as owners.
---
 .../modules/services/databases/postgresql.nix | 44 +++++++++++++------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index fa3bef618caa..a0cf34340d88 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -446,7 +446,7 @@ in
             addS = n: p: optional (p != null) "${n} '${p}'";
             addL = n: p: optional (p != null) "${n} ${toString p}";
           in
-            escapeShellArg (concatStringsSep " " (
+            concatStringsSep " " (
               [ "CREATE DATABASE \"${ps.name}\"" ]
               ++ addS "OWNER" ps.owner
               ++ addS "TEMPLATE" ps.template
@@ -455,7 +455,34 @@ in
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
+          ensureUserGrant = user: mapAttrsToList (database: permission: ''
+              ${psqlCmd "GRANT ${permission} ON ${database} TO \"${user.name}\""}
+            '') user.ensurePermissions;
+
+          ensureUserGrants = concatMap ensureUserGrant cfg.ensureUsers;
+
+          # Makes sure the specified users and databases are available. Note, we
+          # first create the users then the databases to be able to set the
+          # database owner to the newly created user. Finally we set user grants
+          # so that we can refer to both newly created users and databases.
+          ensures = concatStrings (ensureUsers ++ ensureDatabases ++ ensureUserGrants);
         in
           ''
             PSQL="psql --port=${toString cfg.port}"
@@ -471,18 +498,7 @@ in
               ''}
               rm -f "${cfg.dataDir}/.first_startup"
             fi
-          '' + optionalString (cfg.ensureDatabases != []) ''
-            ${concatMapStrings (database: ''
-              $PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${database.name}'" | grep -q 1 || $PSQL -tAc ${createDatabase database}
-            '') cfg.ensureDatabases}
-          '' + ''
-            ${concatMapStrings (user: ''
-              $PSQL -tAc "SELECT 1 FROM pg_roles WHERE rolname='${user.name}'" | grep -q 1 || $PSQL -tAc 'CREATE USER "${user.name}"'
-              ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
-                $PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"'
-              '') user.ensurePermissions)}
-            '') cfg.ensureUsers}
-          '';
+          '' + ensures;
 
         serviceConfig = mkMerge [
           { ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
