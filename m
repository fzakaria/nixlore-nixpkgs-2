From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nextcloud: Move database options into freeForm settings
Date: Mon, 24 Jul 2023 08:08:02 +0000
Message-ID: <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155/commits/6e4546abeeafa5d0ae43d9ba623fe64f2e9771a1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2305.section.md   |   2 +-
 .../manual/release-notes/rl-2405.section.md   |   2 +-
 .../manual/release-notes/rl-2505.section.md   |  11 +-
 nixos/modules/services/web-apps/nextcloud.md  |  30 ++-
 nixos/modules/services/web-apps/nextcloud.nix | 183 +++++++++---------
 nixos/tests/nextcloud/basic.nix               |   2 +-
 .../with-declarative-redis-and-secrets.nix    |  12 +-
 .../nextcloud/with-mysql-and-memcached.nix    |   2 +-
 nixos/tests/nextcloud/with-objectstore.nix    |   2 +-
 .../nextcloud/with-postgresql-and-redis.nix   |   2 +-
 11 files changed, 136 insertions(+), 115 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 29f7f9d51996..c44b77ac7e90 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -527,6 +527,9 @@
   "module-services-nextcloud-basic-usage": [
     "index.html#module-services-nextcloud-basic-usage"
   ],
+  "module-services-nextcloud-external-database": [
+    "index.html#module-services-nextcloud-external-database"
+  ],
   "module-services-nextcloud-pitfalls-during-upgrade": [
     "index.html#module-services-nextcloud-pitfalls-during-upgrade"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index cae573c3452a..4e41f9e5b97f 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -446,7 +446,7 @@ In addition to numerous new and updated packages, this release has the following
 - The `services.mastodon` module now supports connection to a remote `PostgreSQL` database.
 
 - [`services.nextcloud.database.createLocally`](#opt-services.nextcloud.database.createLocally) now uses socket authentication and is no longer compatible with password authentication.
-  - If you want the module to manage the database for you, unset [`services.nextcloud.config.dbpassFile`](#opt-services.nextcloud.config.dbpassFile) (and [`services.nextcloud.config.dbhost`](#opt-services.nextcloud.config.dbhost), if it's set).
+  - If you want the module to manage the database for you, unset `services.nextcloud.config.dbpassFile` and `services.nextcloud.config.dbhost`.
   - If you want to use password authentication **and** create the database locally, you will have to use [`services.mysql`](#opt-services.mysql.enable) to set it up.
 
 - [`services.nextcloud.config.objectstore.s3.sseCKeyFile`](#opt-services.nextcloud.config.objectstore.s3.sseCKeyFile) is a new option to enable server-side encryption with customer provided keys (SSE-C) for your S3 in Nextcloud.
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 0a4aedba87fc..1e343b348cd5 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -704,7 +704,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
 - `services.networkmanager.extraConfig` was renamed to `services.networkmanager.settings` and changed to use the ini type instead of using a multiline string.
 
 - `services.nextcloud.config.dbport` option of the Nextcloud module was removed to match upstream.
-  The port can be specified in [`services.nextcloud.config.dbhost`](#opt-services.nextcloud.config.dbhost).
+  The port can be specified in [`services.nextcloud.settings.dbhost`](#opt-services.nextcloud.settings.dbhost).
 
 - `services.kavita` now uses the free-form option `services.kavita.settings` for the application settings file.
   The options `services.kavita.ipAdresses` and `services.kavita.port` now exist at `services.kavita.settings.IpAddresses`
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index f9cc4337af7e..4a0298fcedd1 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -248,6 +248,15 @@
   instead of the python tester launcher. You can still refer to the python
   launcher via `python3Packages.toPythonApplication python3Packages.playwright`
 
+- `services.nextcloud` has the following options of the `config` namespace moved into [`services.nextcloud.settings`](#opt-services.nextcloud.settings) and renamed to match the name from Nextcloud's `config.php`:
+  - `dbtype` -> [`dbtype`](#opt-services.nextcloud.settings.dbtype),
+  - `dbname` -> [`dbname`](#opt-services.nextcloud.settings.dbname),
+  - `dbuser` -> [`dbuser`](#opt-services.nextcloud.settings.dbuser),
+  - `dbhost` -> [`dbhost`](#opt-services.nextcloud.settings.dbhost) and
+  - `dbtableprefix` -> [`dbtableprefix`](#opt-services.nextcloud.settings.dbtableprefix).
+ Database password should now be supplied as `dbpass` variable via
+ [`secretFile`](#opt-services.nextcloud.secretFile).
+
 - The representation of the flags attributes as shell/environment variables for most Python building setup hooks are now the same as `stdenv.mkDerivation` and other build helpers -- they are space-separated environment variables when `__structuredAttrs = false` and Bash arrays when `__structuredAttrs = true`, and are concatenated to the command without Bash-evaluation. The following behaviour changes are introduced during the conversion:
 
   - The following flags are no longer Bash-expanded before concatenated to the command:
@@ -267,7 +276,7 @@
 
 - `ps3-disc-dumper` was updated to 4.2.5, which removed the CLI project and now exclusively offers the GUI
 
-- [](#opt-services.nextcloud.config.dbtype) is unset by default, the previous default was `sqlite`.
+- [](#opt-services.nextcloud.settings.dbtype) is unset by default, the previous default was `sqlite`.
   This was done because `sqlite` is not a reasonable default since it's
   [not recommended by upstream](https://docs.nextcloud.com/server/30/admin_manual/installation/system_requirements.html)
   and thus doesn't qualify as default.
diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index 316659141e47..7e3d42714715 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -16,7 +16,7 @@ and optionally supports
 [`services.nginx`](#opt-services.nginx.enable)).
 
 For the database, you can set
-[`services.nextcloud.config.dbtype`](#opt-services.nextcloud.config.dbtype) to
+[`services.nextcloud.settings.dbtype`](#opt-services.nextcloud.settings.dbtype) to
 either `sqlite` (the default), `mysql`, or `pgsql`. The simplest is `sqlite`,
 which will be automatically created and managed by the application. For the
 last two, you can easily create a local database by setting
@@ -32,10 +32,8 @@ A very basic configuration may look like this:
     enable = true;
     hostName = "nextcloud.tld";
     database.createLocally = true;
-    config = {
-      dbtype = "pgsql";
-      adminpassFile = "/path/to/admin-pass-file";
-    };
+    config.adminpassFile = "/path/to/admin-pass-file";
+    settings.dbtype = "pgsql";
   };
 
   networking.firewall.allowedTCPPorts = [ 80 443 ];
@@ -56,6 +54,25 @@ it's needed to add them to
 Auto updates for Nextcloud apps can be enabled using
 [`services.nextcloud.autoUpdateApps`](#opt-services.nextcloud.autoUpdateApps.enable).
 
+## Configure external database {#module-services-nextcloud-external-database}
+
+External databases can be configured through `dbtype`, `dbhost`, `dbuser`,
+`dbname`, `dbtableprefix` inside the
+[`services.nextcloud.settings`](#opt-services.nextcloud.settings) scope.
+Specifying `dbpass` is done via [`services.nextcloud.secretFile`](#opt-services.nextcloud.secretFile),
+for example:
+```nix
+{ pkgs, ... }:
+{
+  services.nextcloud.secretFile = "/etc/nextcloud-secret-file";
+}
+environment.etc."nextcloud-secret-file".text = ''
+  {
+    "dbpass": "secret"
+  }
+'';
+```
+
 ## Common problems {#module-services-nextcloud-pitfalls-during-upgrade}
 
   - **General notes.**
@@ -156,8 +173,7 @@ Auto updates for Nextcloud apps can be enabled using
     Cannot decode /run/secrets/nextcloud_secrets, because: Syntax error
     ```
 
-    This can happen if [](#opt-services.nextcloud.secretFile) or
-    [](#opt-services.nextcloud.config.dbpassFile) are managed by
+    This can happen if [](#opt-services.nextcloud.secretFile) is managed by
     [sops-nix](https://github.com/Mic92/sops-nix/).
 
     Here, `/run/secrets/nextcloud_secrets` is a symlink to
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index de6ebeaf5170..5277f87f0d2d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -142,8 +142,8 @@ let
 
   inherit (config.system) stateVersion;
 
-  mysqlLocal = cfg.database.createLocally && cfg.config.dbtype == "mysql";
-  pgsqlLocal = cfg.database.createLocally && cfg.config.dbtype == "pgsql";
+  mysqlLocal = cfg.database.createLocally && cfg.settings.dbtype == "mysql";
+  pgsqlLocal = cfg.database.createLocally && cfg.settings.dbtype == "pgsql";
 
   nextcloudGreaterOrEqualThan = versionAtLeast cfg.package.version;
   nextcloudOlderThan = versionOlder cfg.package.version;
@@ -154,7 +154,7 @@ let
 
   overrideConfig = let
     c = cfg.config;
-    requiresReadSecretFunction = c.dbpassFile != null || c.objectstore.s3.enable;
+    requiresReadSecretFunction = c.objectstore.s3.enable;
     objectstoreConfig = let s3 = c.objectstore.s3; in optionalString s3.enable ''
       'objectstore' => [
         'class' => '\\OC\\Files\\ObjectStore\\S3',
@@ -224,12 +224,6 @@ let
       ],
       ${optionalString (showAppStoreSetting) "'appstoreenabled' => ${renderedAppStoreSetting},"}
       ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
-      ${optionalString (c.dbname != null) "'dbname' => '${c.dbname}',"}
-      ${optionalString (c.dbhost != null) "'dbhost' => '${c.dbhost}',"}
-      ${optionalString (c.dbuser != null) "'dbuser' => '${c.dbuser}',"}
-      ${optionalString (c.dbtableprefix != null) "'dbtableprefix' => '${toString c.dbtableprefix}',"}
-      ${optionalString (c.dbpassFile != null) "'dbpassword' => nix_read_secret('dbpass'),"}
-      'dbtype' => '${c.dbtype}',
       ${objectstoreConfig}
     ];
 
@@ -274,6 +268,18 @@ in {
       [ "services" "nextcloud" "config" "extraTrustedDomains" ] [ "services" "nextcloud" "settings" "trusted_domains" ])
     (mkRenamedOptionModule
       [ "services" "nextcloud" "config" "trustedProxies" ] [ "services" "nextcloud" "settings" "trusted_proxies" ])
+    (mkRenamedOptionModule
+      [ "services" "nextcloud" "config" "dbtype" ] [ "services" "nextcloud" "settings" "dbtype" ])
+    (mkRenamedOptionModule
+      [ "services" "nextcloud" "config" "dbname" ] [ "services" "nextcloud" "settings" "dbname" ])
+    (mkRenamedOptionModule
+      [ "services" "nextcloud" "config" "dbuser" ] [ "services" "nextcloud" "settings" "dbuser" ])
+    (mkRenamedOptionModule
+      [ "services" "nextcloud" "config" "dbhost" ] [ "services" "nextcloud" "settings" "dbhost" ])
+    (mkRenamedOptionModule
+      [ "services" "nextcloud" "config" "dbtableprefix" ] [ "services" "nextcloud" "settings" "dbtableprefix" ])
+    (mkRenamedOptionModule
+      [ "services" "nextcloud" "config" "dbpassFile" ] [ "services" "nextcloud" "secretFile" ])
     (mkRenamedOptionModule ["services" "nextcloud" "extraOptions" ] [ "services" "nextcloud" "settings" ])
   ];
 
@@ -478,53 +484,6 @@ in {
     };
 
     config = {
-      dbtype = mkOption {
-        type = types.enum [ "sqlite" "pgsql" "mysql" ];
-        description = "Database type.";
-      };
-      dbname = mkOption {
-        type = types.nullOr types.str;
-        default = "nextcloud";
-        description = "Database name.";
-      };
-      dbuser = mkOption {
-        type = types.nullOr types.str;
-        default = "nextcloud";
-        description = "Database user.";
-      };
-      dbpassFile = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          The full path to a file that contains the database password.
-        '';
-      };
-      dbhost = mkOption {
-        type = types.nullOr types.str;
-        default =
-          if pgsqlLocal then "/run/postgresql"
-          else if mysqlLocal then "localhost:/run/mysqld/mysqld.sock"
-          else "localhost";
-        defaultText = "localhost";
-        example = "localhost:5000";
-        description = ''
-          Database host (+port) or socket path.
-          If [](#opt-services.nextcloud.database.createLocally) is true and
-          [](#opt-services.nextcloud.config.dbtype) is either `pgsql` or `mysql`,
-          defaults to the correct Unix socket instead.
-        '';
-      };
-      dbtableprefix = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          Table prefix in Nextcloud's database.
-
-          __Note:__ since Nextcloud 20 it's not an option anymore to create a database
-          schema with a custom table prefix. This option only exists for backwards compatibility
-          with installations that were originally provisioned with Nextcloud <20.
-        '';
-      };
       adminuser = mkOption {
         type = types.str;
         default = "root";
@@ -725,6 +684,50 @@ in {
         freeformType = jsonFormat.type;
         options = {
 
+          dbtype = mkOption {
+            type = types.enum [ "sqlite" "pgsql" "mysql" ];
+            default = "sqlite";
+            description = "Database type.";
+          };
+          dbname = mkOption {
+            type = types.nullOr types.str;
+            default = "nextcloud";
+            description = "Database name.";
+          };
+          dbuser = mkOption {
+            type = types.nullOr types.str;
+            default = if cfg.settings.dbtype == "sqlite" then null else "nextcloud";
+            defaultText = literalExpression ''
+              if cfg.settings.dbtype == "sqlite" then null else "nextcloud";
+            '';
+            description = "Database user.";
+          };
+          dbhost = mkOption {
+            type = types.nullOr types.str;
+            default =
+              if pgsqlLocal then "/run/postgresql"
+              else if mysqlLocal then "localhost:/run/mysqld/mysqld.sock"
+              else if cfg.settings.dbtype == "sqlite" then null
+              else "localhost";
+            defaultText = literalExpression ''
+              if pgsqlLocal then "/run/postgresql"
+              else if mysqlLocal then "localhost:/run/mysqld/mysqld.sock"
+              else if cfg.settings.dbtype == "sqlite" then null
+              else "localhost";
+            '';
+            example = "localhost:5000";
+            description = ''
+              Database host (+port) or socket path. Defaults to the correct unix socket
+              instead if [](#opt-services.nextcloud.database.createLocally) is true and
+              [](#opt-services.nextcloud.settings.dbtype) is either `pgsql` or
+              `mysql`.
+            '';
+          };
+          dbtableprefix = mkOption {
+            type = types.str;
+            default = "oc_";
+            description = "Table prefix in Nextcloud database.";
+          };
           loglevel = mkOption {
             type = types.ints.between 0 4;
             default = 2;
@@ -900,8 +903,8 @@ in {
           Using config.services.nextcloud.poolConfig is deprecated and will become unsupported in a future release.
           Please migrate your configuration to config.services.nextcloud.poolSettings.
         '')
-        ++ (optional (cfg.config.dbtableprefix != null) ''
-          Using `services.nextcloud.config.dbtableprefix` is deprecated. Fresh installations with this
+        ++ (optional (cfg.settings.dbtableprefix != null) ''
+          Using `services.nextcloud.settings.dbtableprefix` is deprecated. Fresh installations with this
           option set are not allowed anymore since v20.
 
           If you have an existing installation with a custom table prefix, make sure it is
@@ -915,6 +918,17 @@ in {
         ++ (optional (versionOlder cfg.package.version "31") (upgradeWarning 30 "25.05"))
         ;
 
+      assertions = [
+        {
+          assertion = cfg.settings.dbtype == "sqlite" -> (cfg.settings.dbuser == null && cfg.settings.dbhost == null);
+          message = ''When using sqlite as dbtype, dbuser, dbpass and dbhost should not be set'';
+        }
+        {
+          assertion = builtins.hasAttr "dbpass" cfg.settings != true;
+          message = ''It's discouraged to specify the database password inside the settings option. The secret will be copied into the Nix store and world-readable. Please use secretFile option to specify dbpass setting.'';
+        }
+      ];
+
       services.nextcloud.package = with pkgs;
         mkDefault (
           if pkgs ? nextcloud
@@ -946,25 +960,6 @@ in {
       ];
     }
 
-    { assertions = [
-      { assertion = cfg.database.createLocally -> cfg.config.dbpassFile == null;
-        message = ''
-          Using `services.nextcloud.database.createLocally` with database
-          password authentication is no longer supported.
-
-          If you use an external database (or want to use password auth for any
-          other reason), set `services.nextcloud.database.createLocally` to
-          `false`. The database won't be managed for you (use `services.mysql`
-          if you want to set it up).
-
-          If you want this module to manage your nextcloud database for you,
-          unset `services.nextcloud.config.dbpassFile` and
-          `services.nextcloud.config.dbhost` to use socket authentication
-          instead of password.
-        '';
-      }
-    ]; }
-
     { systemd.timers.nextcloud-cron = {
         wantedBy = [ "timers.target" ];
         after = [ "nextcloud-setup.service" ];
@@ -996,8 +991,8 @@ in {
             '';
             dbpass = {
               arg = "DBPASS";
-              value = if c.dbpassFile != null
-                then ''"$(<"$CREDENTIALS_DIRECTORY/dbpass")"''
+              value = if cfg.secretFile != null
+                then ''"$(${lib.getExe pkgs.jq} -r '.dbpass // ""' "${toString cfg.secretFile}")"''
                 else ''""'';
             };
             adminpass = {
@@ -1006,13 +1001,13 @@ in {
             };
             installFlags = concatStringsSep " \\\n    "
               (mapAttrsToList (k: v: "${k} ${toString v}") {
-              "--database" = ''"${c.dbtype}"'';
+              "--database" = ''"${cfg.settings.dbtype}"'';
               # The following attributes are optional depending on the type of
               # database.  Those that evaluate to null on the left hand side
               # will be omitted.
-              ${if c.dbname != null then "--database-name" else null} = ''"${c.dbname}"'';
-              ${if c.dbhost != null then "--database-host" else null} = ''"${c.dbhost}"'';
-              ${if c.dbuser != null then "--database-user" else null} = ''"${c.dbuser}"'';
+              ${if cfg.settings.dbname != null then "--database-name" else null} = ''"${cfg.settings.dbname}"'';
+              ${if cfg.settings.dbhost != null then "--database-host" else null} = ''"${cfg.settings.dbhost}"'';
+              ${if cfg.settings.dbuser != null then "--database-user" else null} = ''"${cfg.settings.dbuser}"'';
               "--database-pass" = "\"\$${dbpass.arg}\"";
               "--admin-user" = ''"${c.adminuser}"'';
               "--admin-pass" = "\"\$${adminpass.arg}\"";
@@ -1039,13 +1034,11 @@ in {
           path = [ occ ];
           restartTriggers = [ overrideConfig ];
           script = ''
-            ${optionalString (c.dbpassFile != null) ''
-              if [ -z "$(<"$CREDENTIALS_DIRECTORY/dbpass")" ]; then
-                echo "dbpassFile ${c.dbpassFile} is empty!"
-                exit 1
-              fi
-            ''}
-            if [ -z "$(<"$CREDENTIALS_DIRECTORY/adminpass")" ]; then
+            if [ ! -r "${c.adminpassFile}" ]; then
+              echo "adminpassFile ${c.adminpassFile} is not readable by nextcloud:nextcloud! Aborting..."
+              exit 1
+            fi
+            if [ -z "$(<${c.adminpassFile})" ]; then
               echo "adminpassFile ${c.adminpassFile} is empty!"
               exit 1
             fi
@@ -1190,18 +1183,18 @@ in {
       services.mysql = lib.mkIf mysqlLocal {
         enable = true;
         package = lib.mkDefault pkgs.mariadb;
-        ensureDatabases = [ cfg.config.dbname ];
+        ensureDatabases = [ cfg.settings.dbname ];
         ensureUsers = [{
-          name = cfg.config.dbuser;
-          ensurePermissions = { "${cfg.config.dbname}.*" = "ALL PRIVILEGES"; };
+          name = cfg.settings.dbuser;
+          ensurePermissions = { "${cfg.settings.dbname}.*" = "ALL PRIVILEGES"; };
         }];
       };
 
       services.postgresql = mkIf pgsqlLocal {
         enable = true;
-        ensureDatabases = [ cfg.config.dbname ];
+        ensureDatabases = [ cfg.settings.dbname ];
         ensureUsers = [{
-          name = cfg.config.dbuser;
+          name = cfg.settings.dbuser;
           ensureDBOwnership = true;
         }];
       };
diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
index 9faf20a2f5ad..d38405c14f59 100644
--- a/nixos/tests/nextcloud/basic.nix
+++ b/nixos/tests/nextcloud/basic.nix
@@ -59,7 +59,7 @@ runTest (
 
           services.nextcloud = {
             enable = true;
-            config.dbtype = "sqlite";
+            settings.dbtype = "sqlite";
             datadir = "/var/lib/nextcloud-data";
             autoUpdateApps = {
               enable = true;
diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
index 40d231c21cac..4bcc76dbac4a 100644
--- a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
+++ b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
@@ -11,6 +11,7 @@ runTest (
   { config, lib, ... }:
   let
     inherit (config) adminuser;
+    databasePassword = "secret";
   in
   {
     inherit name;
@@ -43,11 +44,10 @@ runTest (
             extraApps.notify_push = config.services.nextcloud.package.packages.apps.notify_push;
             # This test also validates that we can use an "external" database
             database.createLocally = false;
-            config = {
+            settings = {
               dbtype = "pgsql";
               dbname = "nextcloud";
               dbuser = adminuser;
-              dbpassFile = config.services.nextcloud.config.adminpassFile;
             };
 
             secretFile = "/etc/nextcloud-secrets.json";
@@ -77,10 +77,9 @@ runTest (
           services.postgresql = {
             enable = true;
           };
-          systemd.services.postgresql.postStart = lib.mkAfter ''
-            password=$(cat ${config.services.nextcloud.config.dbpassFile})
+          systemd.services.postgresql.postStart = pkgs.lib.mkAfter ''
             ${config.services.postgresql.package}/bin/psql <<EOF
-              CREATE ROLE ${adminuser} WITH LOGIN PASSWORD '$password' CREATEDB;
+              CREATE ROLE ${adminuser} WITH LOGIN PASSWORD '${databasePassword}' CREATEDB;
               CREATE DATABASE nextcloud;
               ALTER DATABASE nextcloud OWNER to ${adminuser};
             EOF
@@ -93,7 +92,8 @@ runTest (
             {
               "redis": {
                 "password": "secret"
-              }
+              },
+              "dbpass": "${databasePassword}"
             }
           '';
         };
diff --git a/nixos/tests/nextcloud/with-mysql-and-memcached.nix b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
index 55b1e5e5695f..6758f0f42d4c 100644
--- a/nixos/tests/nextcloud/with-mysql-and-memcached.nix
+++ b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
@@ -27,7 +27,7 @@ runTest (
               redis = false;
               memcached = true;
             };
-            config.dbtype = "mysql";
+            settings.dbtype = "mysql";
           };
 
           services.memcached.enable = true;
diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
index 5a2a4a6fd0f1..adc1f8efc971 100644
--- a/nixos/tests/nextcloud/with-objectstore.nix
+++ b/nixos/tests/nextcloud/with-objectstore.nix
@@ -36,7 +36,7 @@ runTest (
           networking.firewall.allowedTCPPorts = [ 9000 ];
           environment.systemPackages = [ pkgs.minio-client ];
 
-          services.nextcloud.config.dbtype = "sqlite";
+          services.nextcloud.settings.dbtype = "sqlite";
 
           services.nextcloud.config.objectstore.s3 = {
             enable = true;
diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
index 520aedf5688f..625be68878c8 100644
--- a/nixos/tests/nextcloud/with-postgresql-and-redis.nix
+++ b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
@@ -36,7 +36,7 @@ runTest (
               redis = true;
               memcached = false;
             };
-            config.dbtype = "pgsql";
+            settings.dbtype = "pgsql";
             notify_push = {
               enable = true;
               bendDomainToLocalhost = true;
