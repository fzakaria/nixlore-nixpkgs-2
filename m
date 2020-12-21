From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/mysql: replace usage of initialDatabases, ensureDatabases and ensureUsers with services.mysql.activationScripts
Date: Mon, 21 Dec 2020 20:01:07 +0000
Message-ID: <107342.patch.4341dfe7e9e8@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342/commits/4341dfe7e9e87b6db1888422000e5e39b0605609
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/backup/automysqlbackup.nix       | 15 ++--
 .../modules/services/backup/mysql-backup.nix  | 19 ++---
 nixos/modules/services/mail/sympa.nix         | 15 ++--
 nixos/modules/services/misc/gitea.nix         | 17 ++--
 nixos/modules/services/misc/redmine.nix       | 17 ++--
 nixos/modules/services/misc/zoneminder.nix    | 17 ++--
 .../services/monitoring/zabbix-proxy.nix      | 19 +++--
 .../services/monitoring/zabbix-server.nix     | 19 +++--
 .../services/video/epgstation/default.nix     | 18 +++--
 .../modules/services/web-apps/engelsystem.nix | 16 ++--
 .../modules/services/web-apps/limesurvey.nix  | 19 ++---
 nixos/modules/services/web-apps/mediawiki.nix | 17 ++--
 nixos/modules/services/web-apps/moodle.nix    | 19 ++---
 nixos/modules/services/web-apps/tt-rss.nix    | 20 ++---
 nixos/modules/services/web-apps/wordpress.nix | 17 ++--
 nixos/tests/grafana.nix                       | 15 ++--
 .../mysql/mariadb-galera-mariabackup.nix      | 23 +++---
 nixos/tests/mysql/mariadb-galera-rsync.nix    | 19 +++--
 nixos/tests/mysql/mysql-autobackup.nix        |  6 +-
 nixos/tests/mysql/mysql-backup.nix            |  6 +-
 nixos/tests/mysql/mysql-replication.nix       |  5 +-
 nixos/tests/mysql/mysql.nix                   | 80 +++++++++----------
 nixos/tests/powerdns.nix                      | 13 +--
 nixos/tests/slurm.nix                         | 14 ++--
 nixos/tests/sogo.nix                          | 18 +++--
 25 files changed, 255 insertions(+), 208 deletions(-)

diff --git a/nixos/modules/services/backup/automysqlbackup.nix b/nixos/modules/services/backup/automysqlbackup.nix
index e3a8d1f79934..21533f406764 100644
--- a/nixos/modules/services/backup/automysqlbackup.nix
+++ b/nixos/modules/services/backup/automysqlbackup.nix
@@ -3,7 +3,7 @@
 let
 
   inherit (lib) concatMapStringsSep concatStringsSep isInt isList literalExample;
-  inherit (lib) mapAttrs mapAttrsToList mkDefault mkEnableOption mkIf mkOption optional types;
+  inherit (lib) mapAttrs mapAttrsToList mkDefault mkEnableOption mkIf mkOption types;
 
   cfg = config.services.automysqlbackup;
   pkg = pkgs.automysqlbackup;
@@ -90,6 +90,7 @@ in
 
     systemd.services.automysqlbackup = {
       description = "automysqlbackup service";
+      after = [ "mysql-activation-scripts.service" ];
       serviceConfig = {
         User = user;
         Group = group;
@@ -109,10 +110,14 @@ in
       "d '${cfg.config.backup_dir}' 0750 ${user} ${group} - -"
     ];
 
-    services.mysql.ensureUsers = optional (config.services.mysql.enable && cfg.config.mysql_dump_host == "localhost") {
-      name = user;
-      ensurePermissions = { "*.*" = "SELECT, SHOW VIEW, TRIGGER, LOCK TABLES"; };
-    };
+    services.mysql.activationScripts.automysqlbackup =
+      let
+        unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+      in mkIf (config.services.mysql.enable && cfg.config.mysql_dump_host == "localhost") ''
+        ( echo "create user if not exists '${user}'@'localhost' identified with ${unix_socket};"
+          echo "grant select, show view, trigger, lock tables on *.* to '${user}'@'localhost';"
+        ) | ${config.services.mysql.package}/bin/mysql -N
+      '';
 
   };
 }
diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
index 31d606b141a8..6f14713b1d20 100644
--- a/nixos/modules/services/backup/mysql-backup.nix
+++ b/nixos/modules/services/backup/mysql-backup.nix
@@ -88,15 +88,15 @@ in
       };
     };
 
-    services.mysql.ensureUsers = [{
-      name = cfg.user;
-      ensurePermissions = with lib;
-        let
-          privs = "SELECT, SHOW VIEW, TRIGGER, LOCK TABLES";
-          grant = db: nameValuePair "${db}.*" privs;
-        in
-          listToAttrs (map grant cfg.databases);
-    }];
+    services.mysql.activationScripts.mysql-backup =
+      let
+        unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+      in ''
+
+        ( echo "create user if not exists '${cfg.user}'@'localhost' identified with ${unix_socket};"
+          ${concatMapStringsSep "\n" (db: ''echo "grant select, show view, trigger, lock tables on \`${db}\`.* to '${cfg.user}'@'localhost';"'') cfg.databases}
+        ) | ${config.services.mysql.package}/bin/mysql -N
+      '';
 
     systemd = {
       timers.mysql-backup = {
@@ -110,6 +110,7 @@ in
       };
       services.mysql-backup = {
         description = "Mysql backup service";
+        after = [ "mysql-activation-scripts.service" ];
         enable = true;
         serviceConfig = {
           User = cfg.user;
diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index 491b6dba9aa4..06075650f03f 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -566,12 +566,15 @@ in
     services.mysql = optionalAttrs mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      activationScripts.sympa =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     services.postgresql = optionalAttrs pgsqlLocal {
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index af80e99746be..2bde10ecda5d 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -413,12 +413,15 @@ in
       enable = mkDefault true;
       package = mkDefault pkgs.mariadb;
 
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      activationScripts.gitea =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     systemd.tmpfiles.rules = [
@@ -451,7 +454,7 @@ in
 
     systemd.services.gitea = {
       description = "gitea";
-      after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql.service";
+      after = [ "network.target" ] ++ lib.optional usePostgresql "postgresql.service" ++ lib.optional useMysql "mysql-activation-scripts.service";
       wantedBy = [ "multi-user.target" ];
       path = [ gitea pkgs.gitAndTools.git ];
 
diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 1313bdaccc49..2e4544401ac7 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -245,12 +245,15 @@ in
     services.mysql = mkIf mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      activationScripts.redmine =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     services.postgresql = mkIf pgsqlLocal {
@@ -288,7 +291,7 @@ in
     ];
 
     systemd.services.redmine = {
-      after = [ "network.target" ] ++ optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+      after = [ "network.target" ] ++ optional mysqlLocal "mysql-activation-scripts.service" ++ optional pgsqlLocal "postgresql.service";
       wantedBy = [ "multi-user.target" ];
       environment.RAILS_ENV = "production";
       environment.RAILS_CACHE = "${cfg.stateDir}/cache";
diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index d9d34b7fac9b..22c5f68a6c8c 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -213,11 +213,16 @@ in {
       mysql = lib.mkIf cfg.database.createLocally {
         enable = true;
         package = lib.mkDefault pkgs.mariadb;
-        ensureDatabases = [ cfg.database.name ];
-        ensureUsers = [{
-          name = cfg.database.username;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }];
+
+      activationScripts.zoneminder =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.username}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.username}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
       };
 
       nginx = lib.mkIf useNginx {
@@ -316,7 +321,7 @@ in {
           procps
           psmisc
         ];
-        after = [ "nginx.service" ] ++ lib.optional cfg.database.createLocally "mysql.service";
+        after = [ "nginx.service" ] ++ lib.optional cfg.database.createLocally "mysql-activation-scripts.service";
         wantedBy = [ "multi-user.target" ];
         restartTriggers = [ defaultsFile configFile ];
         preStart = lib.optionalString useCustomDir ''
diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
index 2c8b8b92cb38..d1ca8c994008 100644
--- a/nixos/modules/services/monitoring/zabbix-proxy.nix
+++ b/nixos/modules/services/monitoring/zabbix-proxy.nix
@@ -232,14 +232,17 @@ in
     services.mysql = optionalAttrs mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-    };
 
-    systemd.services.mysql.postStart = mkAfter (optionalString mysqlLocal ''
-      ( echo "CREATE DATABASE IF NOT EXISTS \`${cfg.database.name}\` CHARACTER SET utf8 COLLATE utf8_bin;"
-        echo "CREATE USER IF NOT EXISTS '${cfg.database.user}'@'localhost' IDENTIFIED WITH ${if (getName config.services.mysql.package == getName pkgs.mariadb) then "unix_socket" else "auth_socket"};"
-        echo "GRANT ALL PRIVILEGES ON \`${cfg.database.name}\`.* TO '${cfg.database.user}'@'localhost';"
-      ) | ${config.services.mysql.package}/bin/mysql -N
-    '');
+      activationScripts.zabbix-proxy =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\` character set utf8 collate utf8_bin;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
+    };
 
     services.postgresql = optionalAttrs pgsqlLocal {
       enable = true;
@@ -269,7 +272,7 @@ in
       description = "Zabbix Proxy";
 
       wantedBy = [ "multi-user.target" ];
-      after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+      after = optional mysqlLocal "mysql-activation-scripts.service" ++ optional pgsqlLocal "postgresql.service";
 
       path = [ "/run/wrappers" ] ++ cfg.extraPackages;
       preStart = optionalString pgsqlLocal ''
diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
index c8658634ecb6..1404b109a7c6 100644
--- a/nixos/modules/services/monitoring/zabbix-server.nix
+++ b/nixos/modules/services/monitoring/zabbix-server.nix
@@ -220,14 +220,17 @@ in
     services.mysql = optionalAttrs mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-    };
 
-    systemd.services.mysql.postStart = mkAfter (optionalString mysqlLocal ''
-      ( echo "CREATE DATABASE IF NOT EXISTS \`${cfg.database.name}\` CHARACTER SET utf8 COLLATE utf8_bin;"
-        echo "CREATE USER IF NOT EXISTS '${cfg.database.user}'@'localhost' IDENTIFIED WITH ${if (getName config.services.mysql.package == getName pkgs.mariadb) then "unix_socket" else "auth_socket"};"
-        echo "GRANT ALL PRIVILEGES ON \`${cfg.database.name}\`.* TO '${cfg.database.user}'@'localhost';"
-      ) | ${config.services.mysql.package}/bin/mysql -N
-    '');
+      activationScripts.zabbix-server =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\` character set utf8 collate utf8_bin;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
+    };
 
     services.postgresql = optionalAttrs pgsqlLocal {
       enable = true;
@@ -257,7 +260,7 @@ in
       description = "Zabbix Server";
 
       wantedBy = [ "multi-user.target" ];
-      after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+      after = optional mysqlLocal "mysql-activation-scripts.service" ++ optional pgsqlLocal "postgresql.service";
 
       path = [ "/run/wrappers" ] ++ cfg.extraPackages;
       preStart = ''
diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
index 8d6d431fa55a..e5a6077e478d 100644
--- a/nixos/modules/services/video/epgstation/default.nix
+++ b/nixos/modules/services/video/epgstation/default.nix
@@ -225,12 +225,16 @@ in
     services.mysql = {
       enable = mkDefault true;
       package = mkDefault pkgs.mysql;
-      ensureDatabases = [ cfg.database.name ];
-      # FIXME: enable once mysqljs supports auth_socket
-      # ensureUsers = [ {
-      #   name = username;
-      #   ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-      # } ];
+      activationScripts.epgstation =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            # FIXME: enable once mysqljs supports auth_socket
+            # echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            # echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     services.epgstation.settings = let
@@ -279,7 +283,7 @@ in
       after = [
         "network.target"
       ] ++ optional config.services.mirakurun.enable "mirakurun.service"
-        ++ optional config.services.mysql.enable "mysql.service";
+        ++ optional config.services.mysql.enable "mysql-activation-scripts.service";
 
       serviceConfig = {
         ExecStart = "${pkgs.epgstation}/bin/epgstation start";
diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
index 2e755ae9d523..cd124bd5fea2 100644
--- a/nixos/modules/services/web-apps/engelsystem.nix
+++ b/nixos/modules/services/web-apps/engelsystem.nix
@@ -90,11 +90,15 @@ in {
     services.mysql = mkIf cfg.createDatabase {
       enable = true;
       package = mkDefault pkgs.mysql;
-      ensureUsers = [{
-        name = "engelsystem";
-        ensurePermissions = { "engelsystem.*" = "ALL PRIVILEGES"; };
-      }];
-      ensureDatabases = [ "engelsystem" ];
+      activationScripts.engelsystem =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists engelsystem;"
+            echo "create user if not exists engelsystem@localhost identified with ${unix_socket};"
+            echo "grant all privileges on engelsystem.* to engelsystem@localhost;"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     environment.etc."engelsystem/config.php".source =
@@ -170,7 +174,7 @@ in {
       script = ''
         ${cfg.package}/bin/migrate
       '';
-      after = [ "engelsystem-init.service" "mysql.service" ];
+      after = [ "engelsystem-init.service" ] ++ lib.optional cfg.createDatabase "mysql-activation-scripts.service";
     };
     systemd.services."phpfpm-engelsystem".after =
       [ "engelsystem-migrate.service" ];
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 56265e80957e..2c73abe78eed 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -188,14 +188,15 @@ in
     services.mysql = mkIf mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = {
-            "${cfg.database.name}.*" = "SELECT, CREATE, INSERT, UPDATE, DELETE, ALTER, DROP, INDEX";
-          };
-        }
-      ];
+      activationScripts.limesurvey =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant select, create, insert, update, delete, alter, drop, index on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     services.phpfpm.pools.limesurvey = {
@@ -255,7 +256,7 @@ in
     systemd.services.limesurvey-init = {
       wantedBy = [ "multi-user.target" ];
       before = [ "phpfpm-limesurvey.service" ];
-      after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+      after = optional mysqlLocal "mysql-activation-scripts.service" ++ optional pgsqlLocal "postgresql.service";
       environment.LIMESURVEY_CONFIG = limesurveyConfig;
       script = ''
         # update or install the database as required
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 0a5b6047bb58..da6462588239 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -375,12 +375,15 @@ in
     services.mysql = mkIf cfg.database.createLocally {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      activationScripts.mediawiki =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     services.phpfpm.pools.mediawiki = {
@@ -429,7 +432,7 @@ in
     systemd.services.mediawiki-init = {
       wantedBy = [ "multi-user.target" ];
       before = [ "phpfpm-mediawiki.service" ];
-      after = optional cfg.database.createLocally "mysql.service";
+      after = optional cfg.database.createLocally "mysql-activation-scripts.service";
       script = ''
         if ! test -e "${stateDir}/secret.key"; then
           tr -dc A-Za-z0-9 </dev/urandom 2>/dev/null | head -c 64 > ${stateDir}/secret.key
diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index 8887136ea5e7..8f1af8352784 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -203,14 +203,15 @@ in
     services.mysql = mkIf mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = {
-            "${cfg.database.name}.*" = "SELECT, INSERT, UPDATE, DELETE, CREATE, CREATE TEMPORARY TABLES, DROP, INDEX, ALTER";
-          };
-        }
-      ];
+      activationScripts.moodle =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant select, insert, update, delete, create, create temporary tables, drop, index, alter on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     services.postgresql = mkIf pgsqlLocal {
@@ -264,7 +265,7 @@ in
     systemd.services.moodle-init = {
       wantedBy = [ "multi-user.target" ];
       before = [ "phpfpm-moodle.service" ];
-      after = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+      after = optional mysqlLocal "mysql-activation-scripts.service" ++ optional pgsqlLocal "postgresql.service";
       environment.MOODLE_CONFIG = moodleConfig;
       script = ''
         ${phpExt}/bin/php ${cfg.package}/share/moodle/admin/cli/check_database_schema.php && rc=$? || rc=$?
diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 6a29f10d1195..51869d5becba 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -638,22 +638,22 @@ let
         };
 
         wantedBy = [ "multi-user.target" ];
-        requires = optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
+        requires = optional mysqlLocal "mysql-activation-scripts.service" ++ optional pgsqlLocal "postgresql.service";
         after = [ "network.target" ] ++ optional mysqlLocal "mysql.service" ++ optional pgsqlLocal "postgresql.service";
     };
 
     services.mysql = mkIf mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mysql;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        {
-          name = cfg.user;
-          ensurePermissions = {
-            "${cfg.database.name}.*" = "ALL PRIVILEGES";
-          };
-        }
-      ];
+      activationScripts.tt-rss =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '';
     };
 
     services.postgresql = mkIf pgsqlLocal {
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 5fbe53221ae8..6023026bba08 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -277,12 +277,15 @@ in
     services.mysql = mkIf (any (v: v.database.createLocally) (attrValues eachSite)) {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = mapAttrsToList (hostName: cfg: cfg.database.name) eachSite;
-      ensureUsers = mapAttrsToList (hostName: cfg:
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ) eachSite;
+      activationScripts.wordpress =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == lib.getName pkgs.mariadb) then "unix_socket" else "auth_socket";
+        in concatMapStringsSep "\n" (cfg: optionalString cfg.database.createLocally ''
+          ( echo "create database if not exists \`${cfg.database.name}\`;"
+            echo "create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};"
+            echo "grant all privileges on \`${cfg.database.name}\`.* to '${cfg.database.user}'@'localhost';"
+          ) | ${config.services.mysql.package}/bin/mysql -N
+        '') (attrValues eachSite);
     };
 
     services.phpfpm.pools = mapAttrs' (hostName: cfg: (
@@ -342,7 +345,7 @@ in
         nameValuePair "wordpress-init-${hostName}" {
           wantedBy = [ "multi-user.target" ];
           before = [ "phpfpm-wordpress-${hostName}.service" ];
-          after = optional cfg.database.createLocally "mysql.service";
+          after = optional cfg.database.createLocally "mysql-activation-scripts.service";
           script = secretsScript (stateDir hostName);
 
           serviceConfig = {
diff --git a/nixos/tests/grafana.nix b/nixos/tests/grafana.nix
index 4b453ece7f1e..d5be9ea26ad2 100644
--- a/nixos/tests/grafana.nix
+++ b/nixos/tests/grafana.nix
@@ -37,14 +37,15 @@ let
       services.grafana.database.user = "grafana";
       services.mysql = {
         enable = true;
-        ensureDatabases = [ "grafana" ];
-        ensureUsers = [{
-          name = "grafana";
-          ensurePermissions."grafana.*" = "ALL PRIVILEGES";
-        }];
         package = pkgs.mariadb;
+        activationScripts.grafana = ''
+          ( echo "create database if not exists grafana;"
+            echo "create user if not exists 'grafana'@'localhost' identified with unix_socket;"
+            echo "grant all privileges on grafana.* to 'grafana'@'localhost';"
+          ) | ${pkgs.mariadb}/bin/mysql -N
+        '';
       };
-      systemd.services.grafana.after = [ "mysql.service" ];
+      systemd.services.grafana.after = [ "mysql-activation-scripts.service" ];
     };
   };
 
@@ -86,7 +87,7 @@ in {
 
     with subtest("Successful API query as admin user with mysql db"):
         mysql.wait_for_unit("grafana.service")
-        mysql.wait_for_unit("mysql.service")
+        mysql.wait_for_unit("mysql-activation-scripts.service")
         mysql.wait_for_open_port(3000)
         mysql.wait_for_open_port(3306)
         mysql.succeed(
diff --git a/nixos/tests/mysql/mariadb-galera-mariabackup.nix b/nixos/tests/mysql/mariadb-galera-mariabackup.nix
index cae55878060c..ed25edbc3d7d 100644
--- a/nixos/tests/mysql/mariadb-galera-mariabackup.nix
+++ b/nixos/tests/mysql/mariadb-galera-mariabackup.nix
@@ -38,16 +38,13 @@ in {
       services.mysql = {
         enable = true;
         package = pkgs.mariadb;
-        ensureDatabases = [ "testdb" ];
-        ensureUsers = [{
-          name = "testuser";
-          ensurePermissions = {
-            "testdb.*" = "ALL PRIVILEGES";
-          };
-        }];
-        initialScript = pkgs.writeText "mariadb-init.sql" ''
-          GRANT ALL PRIVILEGES ON *.* TO 'check_repl'@'localhost' IDENTIFIED BY 'check_pass' WITH GRANT OPTION;
-          FLUSH PRIVILEGES;
+        activationScripts.mariadb-galera-mariabackup = ''
+          ( echo "grant all privileges on *.* to 'check_repl'@'localhost' identified by 'check_pass' with grant option;"
+            echo "create database if not exists testdb;"
+            echo "create user if not exists 'testuser'@'localhost' identified with unix_socket;"
+            echo "grant all privileges on testdb.* to 'testuser'@'localhost';"
+            echo "flush privileges;"
+          ) | ${pkgs.mariadb}/bin/mysql -N
         '';
         settings = {
           mysqld = {
@@ -169,7 +166,7 @@ in {
 
   testScript = ''
     galera_01.start()
-    galera_01.wait_for_unit("mysql")
+    galera_01.wait_for_unit("mysql-activation-scripts.service")
     galera_01.wait_for_open_port(3306)
     galera_01.succeed(
         "sudo -u testuser mysql -u testuser -e 'use testdb; create table db1 (test_id INT, PRIMARY KEY (test_id)) ENGINE = InnoDB;'"
@@ -178,10 +175,10 @@ in {
         "sudo -u testuser mysql -u testuser -e 'use testdb; insert into db1 values (37);'"
     )
     galera_02.start()
-    galera_02.wait_for_unit("mysql")
+    galera_02.wait_for_unit("mysql-activation-scripts.service")
     galera_02.wait_for_open_port(3306)
     galera_03.start()
-    galera_03.wait_for_unit("mysql")
+    galera_03.wait_for_unit("mysql-activation-scripts.service")
     galera_03.wait_for_open_port(3306)
     galera_02.succeed(
         "sudo -u testuser mysql -u testuser -e 'use testdb; select test_id from db1;' -N | grep 37"
diff --git a/nixos/tests/mysql/mariadb-galera-rsync.nix b/nixos/tests/mysql/mariadb-galera-rsync.nix
index 4318efae8a93..1c9cb9adcced 100644
--- a/nixos/tests/mysql/mariadb-galera-rsync.nix
+++ b/nixos/tests/mysql/mariadb-galera-rsync.nix
@@ -38,13 +38,12 @@ in {
       services.mysql = {
         enable = true;
         package = pkgs.mariadb;
-        ensureDatabases = [ "testdb" ];
-        ensureUsers = [{
-          name = "testuser";
-          ensurePermissions = {
-            "testdb.*" = "ALL PRIVILEGES";
-          };
-        }];
+        activationScripts.mariadb-galera-rsync = ''
+          ( echo "create database if not exists testdb;"
+            echo "create user if not exists 'testuser'@'localhost' identified with unix_socket;"
+            echo "grant all privileges on testdb.* to 'testuser'@'localhost';"
+          ) | ${pkgs.mariadb}/bin/mysql -N
+        '';
         settings = {
           mysqld = {
             bind_address = "0.0.0.0";
@@ -162,7 +161,7 @@ in {
 
   testScript = ''
     galera_04.start()
-    galera_04.wait_for_unit("mysql")
+    galera_04.wait_for_unit("mysql-activation-scripts.service")
     galera_04.wait_for_open_port(3306)
     galera_04.succeed(
         "sudo -u testuser mysql -u testuser -e 'use testdb; create table db1 (test_id INT, PRIMARY KEY (test_id)) ENGINE = InnoDB;'"
@@ -171,10 +170,10 @@ in {
         "sudo -u testuser mysql -u testuser -e 'use testdb; insert into db1 values (41);'"
     )
     galera_05.start()
-    galera_05.wait_for_unit("mysql")
+    galera_05.wait_for_unit("mysql-activation-scripts.service")
     galera_05.wait_for_open_port(3306)
     galera_06.start()
-    galera_06.wait_for_unit("mysql")
+    galera_06.wait_for_unit("mysql-activation-scripts.service")
     galera_06.wait_for_open_port(3306)
     galera_05.succeed(
         "sudo -u testuser mysql -u testuser -e 'use testdb; select test_id from db1;' -N | grep 41"
diff --git a/nixos/tests/mysql/mysql-autobackup.nix b/nixos/tests/mysql/mysql-autobackup.nix
index 65576e52a537..f35f1b84ac17 100644
--- a/nixos/tests/mysql/mysql-autobackup.nix
+++ b/nixos/tests/mysql/mysql-autobackup.nix
@@ -9,7 +9,11 @@ import ./../make-test-python.nix ({ pkgs, lib, ... }:
     {
       services.mysql.enable = true;
       services.mysql.package = pkgs.mysql;
-      services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+      services.mysql.initialScript = pkgs.writeText "mysql-backup.sql" ''
+        create database if not exists testdb;
+        use testdb;
+        ${builtins.readFile ./testdb.sql}
+      '';
 
       services.automysqlbackup.enable = true;
     };
diff --git a/nixos/tests/mysql/mysql-backup.nix b/nixos/tests/mysql/mysql-backup.nix
index c4c1079a8a64..f4ef8b1cdbcf 100644
--- a/nixos/tests/mysql/mysql-backup.nix
+++ b/nixos/tests/mysql/mysql-backup.nix
@@ -9,8 +9,12 @@ import ./../make-test-python.nix ({ pkgs, ... } : {
     master = { pkgs, ... }: {
       services.mysql = {
         enable = true;
-        initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
         package = pkgs.mysql;
+        initialScript = pkgs.writeText "mysql-backup.sql" ''
+          create database if not exists testdb;
+          use testdb;
+          ${builtins.readFile ./testdb.sql}
+        '';
       };
 
       services.mysqlBackup = {
diff --git a/nixos/tests/mysql/mysql-replication.nix b/nixos/tests/mysql/mysql-replication.nix
index b5e003250193..b524dd3e7d4a 100644
--- a/nixos/tests/mysql/mysql-replication.nix
+++ b/nixos/tests/mysql/mysql-replication.nix
@@ -22,7 +22,10 @@ in
         services.mysql.replication.slaveHost = "%";
         services.mysql.replication.masterUser = replicateUser;
         services.mysql.replication.masterPassword = replicatePassword;
-        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+        services.mysql.activationScripts.mysql-replication = ''
+          ${pkgs.mysql}/bin/mysql -N -e "create database if not exists testdb;"
+          ${pkgs.mysql}/bin/mysql -N testdb < ${./testdb.sql}
+        '';
         networking.firewall.allowedTCPPorts = [ 3306 ];
       };
 
diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
index 5437a2860437..6b157262b349 100644
--- a/nixos/tests/mysql/mysql.nix
+++ b/nixos/tests/mysql/mysql.nix
@@ -12,27 +12,26 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
         users.users.testuser = { };
         users.users.testuser2 = { };
         services.mysql.enable = true;
-        services.mysql.initialDatabases = [
-          { name = "testdb3"; schema = ./testdb.sql; }
-        ];
         # note that using pkgs.writeText here is generally not a good idea,
         # as it will store the password in world-readable /nix/store ;)
         services.mysql.initialScript = pkgs.writeText "mysql-init.sql" ''
           CREATE USER 'testuser3'@'localhost' IDENTIFIED BY 'secure';
           GRANT ALL PRIVILEGES ON testdb3.* TO 'testuser3'@'localhost';
         '';
-        services.mysql.ensureDatabases = [ "testdb" "testdb2" ];
-        services.mysql.ensureUsers = [{
-          name = "testuser";
-          ensurePermissions = {
-            "testdb.*" = "ALL PRIVILEGES";
-          };
-        } {
-          name = "testuser2";
-          ensurePermissions = {
-            "testdb2.*" = "ALL PRIVILEGES";
-          };
-        }];
+        services.mysql.activationScripts.mysql57 = ''
+          ( echo "create database if not exists testdb;"
+            echo "create user if not exists 'testuser'@'localhost' identified with auth_socket;"
+            echo "grant all privileges on testdb.* to 'testuser'@'localhost';"
+
+            echo "create database if not exists testdb2;"
+            echo "create user if not exists 'testuser2'@'localhost' identified with auth_socket;"
+            echo "grant all privileges on testdb2.* to 'testuser2'@'localhost';"
+
+            echo "create database if not exists testdb3;"
+          ) | ${pkgs.mysql57}/bin/mysql -N
+
+          ${pkgs.mysql57}/bin/mysql -N testdb3 < ${./testdb.sql}
+        '';
         services.mysql.package = pkgs.mysql57;
       };
 
@@ -47,27 +46,26 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
         users.users.testuser = { };
         users.users.testuser2 = { };
         services.mysql.enable = true;
-        services.mysql.initialDatabases = [
-          { name = "testdb3"; schema = ./testdb.sql; }
-        ];
         # note that using pkgs.writeText here is generally not a good idea,
         # as it will store the password in world-readable /nix/store ;)
         services.mysql.initialScript = pkgs.writeText "mysql-init.sql" ''
           CREATE USER 'testuser3'@'localhost' IDENTIFIED BY 'secure';
           GRANT ALL PRIVILEGES ON testdb3.* TO 'testuser3'@'localhost';
         '';
-        services.mysql.ensureDatabases = [ "testdb" "testdb2" ];
-        services.mysql.ensureUsers = [{
-          name = "testuser";
-          ensurePermissions = {
-            "testdb.*" = "ALL PRIVILEGES";
-          };
-        } {
-          name = "testuser2";
-          ensurePermissions = {
-            "testdb2.*" = "ALL PRIVILEGES";
-          };
-        }];
+        services.mysql.activationScripts.mysql80 = ''
+          ( echo "create database if not exists testdb;"
+            echo "create user if not exists 'testuser'@'localhost' identified with auth_socket;"
+            echo "grant all privileges on testdb.* to 'testuser'@'localhost';"
+
+            echo "create database if not exists testdb2;"
+            echo "create user if not exists 'testuser2'@'localhost' identified with auth_socket;"
+            echo "grant all privileges on testdb2.* to 'testuser2'@'localhost';"
+
+            echo "create database if not exists testdb3;"
+          ) | ${pkgs.mysql80}/bin/mysql -N
+
+          ${pkgs.mysql80}/bin/mysql -N testdb3 < ${./testdb.sql}
+        '';
         services.mysql.package = pkgs.mysql80;
       };
 
@@ -84,18 +82,16 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
           DELETE FROM mysql.user WHERE user = ''';
           FLUSH PRIVILEGES;
         '';
-        services.mysql.ensureDatabases = [ "testdb" "testdb2" ];
-        services.mysql.ensureUsers = [{
-          name = "testuser";
-          ensurePermissions = {
-            "testdb.*" = "ALL PRIVILEGES";
-          };
-        } {
-          name = "testuser2";
-          ensurePermissions = {
-            "testdb2.*" = "ALL PRIVILEGES";
-          };
-        }];
+        services.mysql.activationScripts.mariadb = ''
+          ( echo "create database if not exists testdb;"
+            echo "create user if not exists 'testuser'@'localhost' identified with unix_socket;"
+            echo "grant all privileges on testdb.* to 'testuser'@'localhost';"
+
+            echo "create database if not exists testdb2;"
+            echo "create user if not exists 'testuser2'@'localhost' identified with unix_socket;"
+            echo "grant all privileges on testdb2.* to 'testuser2'@'localhost';"
+          ) | ${pkgs.mariadb}/bin/mysql -N
+        '';
         services.mysql.settings = {
           mysqld = {
             plugin-load-add = [ "ha_tokudb.so" "ha_rocksdb.so" ];
diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index d025934ad2b3..4d520d0acca0 100644
--- a/nixos/tests/powerdns.nix
+++ b/nixos/tests/powerdns.nix
@@ -15,11 +15,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     services.mysql = {
       enable = true;
       package = pkgs.mariadb;
-      ensureDatabases = [ "powerdns" ];
-      ensureUsers = lib.singleton
-        { name = "pdns";
-          ensurePermissions = { "powerdns.*" = "ALL PRIVILEGES"; };
-        };
+      activationScripts.powerdns = ''
+        ( echo "create database if not exists powerdns;"
+          echo "create user if not exists 'pdns'@'localhost' identified with unix_socket;"
+          echo "grant all privileges on powerdns.* to 'pdns'@'localhost';"
+        ) | ${pkgs.mariadb}/bin/mysql -N
+      '';
     };
 
     environment.systemPackages = with pkgs;
@@ -30,7 +31,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     import re
 
     with subtest("PowerDNS database exists"):
-        server.wait_for_unit("mysql")
+        server.wait_for_unit("mysql-activation-scripts.service")
         server.succeed("echo 'SHOW DATABASES;' | sudo -u pdns mysql -u pdns >&2")
 
     with subtest("Loading the MySQL schema works"):
diff --git a/nixos/tests/slurm.nix b/nixos/tests/slurm.nix
index 97e031a62793..2b559503c79a 100644
--- a/nixos/tests/slurm.nix
+++ b/nixos/tests/slurm.nix
@@ -100,15 +100,12 @@ in {
         services.mysql = {
           enable = true;
           package = pkgs.mariadb;
-          initialScript = pkgs.writeText "mysql-init.sql" ''
-            CREATE USER 'slurm'@'localhost' IDENTIFIED BY 'password123';
-            GRANT ALL PRIVILEGES ON slurm_acct_db.* TO 'slurm'@'localhost';
+          activationScripts.slurm = ''
+            ( echo "create database if not exists slurm_acct_db;"
+              echo "create user if not exists 'slurm'@'localhost' identified by 'password123';"
+              echo "grant all privileges on slurm_acct_db.* to 'slurm'@'localhost';"
+            ) | ${pkgs.mariadb}/bin/mysql -N
           '';
-          ensureDatabases = [ "slurm_acct_db" ];
-          ensureUsers = [{
-            ensurePermissions = { "slurm_acct_db.*" = "ALL PRIVILEGES"; };
-            name = "slurm";
-          }];
           extraOptions = ''
             # recommendations from: https://slurm.schedmd.com/accounting.html#mysql-configuration
             innodb_buffer_pool_size=1024M
@@ -116,6 +113,7 @@ in {
             innodb_lock_wait_timeout=900
           '';
         };
+        systemd.services.slurmdbd.after = [ "mysql-activation-scripts.service" ];
       };
 
     node1 = computeNode;
diff --git a/nixos/tests/sogo.nix b/nixos/tests/sogo.nix
index 016331a9eed6..4957428c23a1 100644
--- a/nixos/tests/sogo.nix
+++ b/nixos/tests/sogo.nix
@@ -10,16 +10,18 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
       services.mysql = {
         enable = true;
-        package = pkgs.mysql;
-        ensureDatabases = [ "sogo" ];
-        ensureUsers = [{
-          name = "sogo";
-          ensurePermissions = {
-            "sogo.*" = "ALL PRIVILEGES";
-          };
-        }];
+        package = pkgs.mariadb;
+        activationScripts.sogo = ''
+          ( echo "create database if not exists sogo;"
+            echo "create user if not exists 'sogo'@'localhost' identified with unix_socket;"
+            echo "grant all privileges on sogo.* to 'sogo'@'localhost';"
+          ) | ${pkgs.mariadb}/bin/mysql -N
+        '';
       };
 
+      systemd.services.sogo.after = [ "mysql-activation-scripts.service" ];
+      systemd.services.sogo-ealarms.after = [ "mysql-activation-scripts.service" ];
+
       services.sogo = {
         enable = true;
         timezone = "Europe/Berlin";
