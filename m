From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mysql: add statements option to replace initialDatabases, ensureDatabases, and ensureUsers options
Date: Tue, 28 Jul 2020 01:04:54 +0000
Message-ID: <94048.patch.f5c0c785bb38@nixpkgs.nixlore.dev>
In-Reply-To: <94048@nixpkgs.nixlore.dev>
References: <94048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94048/commits/f5c0c785bb3819ecdd108e883c10922e039f032d
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 185 +++++----------------
 1 file changed, 38 insertions(+), 147 deletions(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 2e8c5b7640b2..a523a13dcb1b 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -18,12 +18,17 @@ let
     optionalString (cfg.extraOptions != null) "[mysqld]\n${cfg.extraOptions}"
   );
 
+  statementsScript = pkgs.writeText "startup.sql" cfg.statements;
+
 in
 
 {
   imports = [
     (mkRemovedOptionModule [ "services" "mysql" "pidDir" ] "Don't wait for pidfiles, describe dependencies through systemd")
     (mkRemovedOptionModule [ "services" "mysql" "rootPassword" ] "Use socket authentication or set the password outside of the nix store.")
+    (mkRemovedOptionModule [ "services" "mysql" "initialDatabases" ] "This option often resulted in systems which weren't reproducible. If you wish to provision databases please review the services.mysql.statements option and carefully consider the pros and cons of this option with respect to reproduciblity.")
+    (mkRemovedOptionModule [ "services" "mysql" "ensureDatabases" ] "This option often resulted in systems which weren't reproducible. If you wish to provision databases please review the services.mysql.statements option and carefully consider the pros and cons of this option with respect to reproduciblity.")
+    (mkRemovedOptionModule [ "services" "mysql" "ensureUsers" ] "This option often resulted in systems which weren't reproducible. If you wish to provision databases please review the services.mysql.statements option and carefully consider the pros and cons of this option with respect to reproduciblity.")
   ];
 
   ###### interface
@@ -121,6 +126,36 @@ in
         '';
       };
 
+      statements = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          <emphasis>Idempotent</emphasis> SQL statements to be executed by MySQL. Useful for:
+          <itemizedlist>
+            <listitem><para>creating databases</para></listitem>
+            <listitem><para>creating local accounts with socket authentication</para></listitem>
+            <listitem><para>granting certain permissions on a database</para></listitem>
+          </itemizedlist>
+
+          <warning>
+            <para>
+              This should <emphasis>NOT</emphasis> contain any sensitive data such as credentials
+              because the contents of this option will end up in the world readable nix store.
+            </para>
+            <para>
+              Using this option can result in systems which are not reproducible, working against
+              the general Nix philosophy. You are advised to exercise caution when using this
+              option, carefully weighing the pros and cons with respect to reproduciblity.
+            </para>
+          </warning>
+        '';
+        example = literalExample ''
+          create database if not exists `nextcloud`;
+          create user if not exists 'nextcloud'@'localhost' identified with unix_socket;
+          grant all privileges on nextcloud.* to 'nextcloud'@'localhost';
+        '';
+      };
+
       extraOptions = mkOption {
         type = with types; nullOr lines;
         default = null;
@@ -138,117 +173,12 @@ in
         '';
       };
 
-      initialDatabases = mkOption {
-        type = types.listOf (types.submodule {
-          options = {
-            name = mkOption {
-              type = types.str;
-              description = ''
-                The name of the database to create.
-              '';
-            };
-            schema = mkOption {
-              type = types.nullOr types.path;
-              default = null;
-              description = ''
-                The initial schema of the database; if null (the default),
-                an empty database is created.
-              '';
-            };
-          };
-        });
-        default = [];
-        description = ''
-          List of database names and their initial schemas that should be used to create databases on the first startup
-          of MySQL. The schema attribute is optional: If not specified, an empty database is created.
-        '';
-        example = [
-          { name = "foodatabase"; schema = literalExample "./foodatabase.sql"; }
-          { name = "bardatabase"; }
-        ];
-      };
-
       initialScript = mkOption {
         type = types.nullOr types.path;
         default = null;
         description = "A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database";
       };
 
-      ensureDatabases = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        description = ''
-          Ensures that the specified databases exist.
-          This option will never delete existing databases, especially not when the value of this
-          option is changed. This means that databases created once through this option or
-          otherwise have to be removed manually.
-        '';
-        example = [
-          "nextcloud"
-          "matomo"
-        ];
-      };
-
-      ensureUsers = mkOption {
-        type = types.listOf (types.submodule {
-          options = {
-            name = mkOption {
-              type = types.str;
-              description = ''
-                Name of the user to ensure.
-              '';
-            };
-            ensurePermissions = mkOption {
-              type = types.attrsOf types.str;
-              default = {};
-              description = ''
-                Permissions to ensure for the user, specified as attribute set.
-                The attribute names specify the database and tables to grant the permissions for,
-                separated by a dot. You may use wildcards here.
-                The attribute values specfiy the permissions to grant.
-                You may specify one or multiple comma-separated SQL privileges here.
-
-                For more information on how to specify the target
-                and on which privileges exist, see the
-                <link xlink:href="https://mariadb.com/kb/en/library/grant/">GRANT syntax</link>.
-                The attributes are used as <code>GRANT ''${attrName} ON ''${attrValue}</code>.
-              '';
-              example = literalExample ''
-                {
-                  "database.*" = "ALL PRIVILEGES";
-                  "*.*" = "SELECT, LOCK TABLES";
-                }
-              '';
-            };
-          };
-        });
-        default = [];
-        description = ''
-          Ensures that the specified users exist and have at least the ensured permissions.
-          The MySQL users will be identified using Unix socket authentication. This authenticates the Unix user with the
-          same name only, and that without the need for a password.
-          This option will never delete existing users or remove permissions, especially not when the value of this
-          option is changed. This means that users created and permissions assigned once through this option or
-          otherwise have to be removed manually.
-        '';
-        example = literalExample ''
-          [
-            {
-              name = "nextcloud";
-              ensurePermissions = {
-                "nextcloud.*" = "ALL PRIVILEGES";
-              };
-            }
-            {
-              name = "backup";
-              ensurePermissions = {
-                "*.*" = "SELECT, LOCK TABLES";
-              };
-            }
-          ]
-        '';
-      };
-
       replication = {
         role = mkOption {
           type = types.enum [ "master" "slave" "none" ];
@@ -345,7 +275,7 @@ in
 
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
-        restartTriggers = [ cfg.configFile ];
+        restartTriggers = [ cfg.configFile statementsScript ];
 
         unitConfig.RequiresMountsFor = "${cfg.dataDir}";
 
@@ -397,29 +327,6 @@ in
 
                 if [ -f ${cfg.dataDir}/mysql_init ]
                 then
-                    ${concatMapStrings (database: ''
-                      # Create initial databases
-                      if ! test -e "${cfg.dataDir}/${database.name}"; then
-                          echo "Creating initial database: ${database.name}"
-                          ( echo 'create database `${database.name}`;'
-
-                            ${optionalString (database.schema != null) ''
-                            echo 'use `${database.name}`;'
-
-                            # TODO: this silently falls through if database.schema does not exist,
-                            # we should catch this somehow and exit, but can't do it here because we're in a subshell.
-                            if [ -f "${database.schema}" ]
-                            then
-                                cat ${database.schema}
-                            elif [ -d "${database.schema}" ]
-                            then
-                                cat ${database.schema}/mysql-databases/*.sql
-                            fi
-                            ''}
-                          ) | ${mysql}/bin/mysql -u root -N
-                      fi
-                    '') cfg.initialDatabases}
-
                     ${optionalString (cfg.replication.role == "master")
                       ''
                         # Set up the replication master
@@ -452,26 +359,10 @@ in
                     rm ${cfg.dataDir}/mysql_init
                 fi
 
-                ${optionalString (cfg.ensureDatabases != []) ''
-                  (
-                  ${concatMapStrings (database: ''
-                    echo "CREATE DATABASE IF NOT EXISTS \`${database}\`;"
-                  '') cfg.ensureDatabases}
-                  ) | ${mysql}/bin/mysql -u root -N
-                ''}
-
-                ${concatMapStrings (user:
-                  ''
-                    ( echo "CREATE USER IF NOT EXISTS '${user.name}'@'localhost' IDENTIFIED WITH ${if isMariaDB then "unix_socket" else "auth_socket"};"
-                      ${concatStringsSep "\n" (mapAttrsToList (database: permission: ''
-                        echo "GRANT ${permission} ON ${database} TO '${user.name}'@'localhost';"
-                      '') user.ensurePermissions)}
-                    ) | ${mysql}/bin/mysql -u root -N
-                  '') cfg.ensureUsers}
+                ${cfg.package}/bin/mysql -u root -N < ${statementsScript}
               '';
             in
-              # ensureDatbases & ensureUsers depends on this script being run as root
-              # when the user has secured their mysql install
+              # various scripts currently require being run as root when the user has secured their mysql install
               "+${setupScript}";
           # User and group
           User = cfg.user;
