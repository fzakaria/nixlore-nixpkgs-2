From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mysql: replace usage of deprecated ensureDatabases and ensureUsers options with statements
Date: Tue, 28 Jul 2020 01:04:55 +0000
Message-ID: <94048.patch.e233e298fd78@nixpkgs.nixlore.dev>
In-Reply-To: <94048@nixpkgs.nixlore.dev>
References: <94048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94048/commits/e233e298fd78df455646f23706424ea15adc0580
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/backup/automysqlbackup.nix | 13 ++++++++-----
 nixos/modules/services/mail/sympa.nix           | 14 ++++++++------
 nixos/modules/services/misc/gitea.nix           | 15 ++++++++-------
 nixos/modules/services/misc/redmine.nix         | 14 ++++++++------
 nixos/modules/services/misc/zoneminder.nix      | 13 ++++++++-----
 .../services/monitoring/zabbix-proxy.nix        | 14 ++++++++------
 .../services/monitoring/zabbix-server.nix       | 14 ++++++++------
 nixos/modules/services/web-apps/engelsystem.nix | 13 ++++++++-----
 nixos/modules/services/web-apps/limesurvey.nix  | 16 ++++++++--------
 nixos/modules/services/web-apps/mediawiki.nix   | 14 ++++++++------
 nixos/modules/services/web-apps/moodle.nix      | 16 ++++++++--------
 nixos/modules/services/web-apps/tt-rss.nix      | 17 ++++++++---------
 nixos/modules/services/web-apps/wordpress.nix   | 14 ++++++++------
 .../tests/mysql/mariadb-galera-mariabackup.nix  | 12 ++++--------
 nixos/tests/mysql/mariadb-galera-rsync.nix      | 12 +++++-------
 nixos/tests/mysql/mysql-autobackup.nix          |  7 +++++--
 nixos/tests/mysql/mysql-backup.nix              |  6 +++++-
 nixos/tests/mysql/mysql-replication.nix         |  6 +++++-
 18 files changed, 128 insertions(+), 102 deletions(-)

diff --git a/nixos/modules/services/backup/automysqlbackup.nix b/nixos/modules/services/backup/automysqlbackup.nix
index e3a8d1f79934..e4b766a053c4 100644
--- a/nixos/modules/services/backup/automysqlbackup.nix
+++ b/nixos/modules/services/backup/automysqlbackup.nix
@@ -3,7 +3,7 @@
 let
 
   inherit (lib) concatMapStringsSep concatStringsSep isInt isList literalExample;
-  inherit (lib) mapAttrs mapAttrsToList mkDefault mkEnableOption mkIf mkOption optional types;
+  inherit (lib) mapAttrs mapAttrsToList mkDefault mkEnableOption mkIf mkOption optionalString types;
 
   cfg = config.services.automysqlbackup;
   pkg = pkgs.automysqlbackup;
@@ -109,10 +109,13 @@ in
       "d '${cfg.config.backup_dir}' 0750 ${user} ${group} - -"
     ];
 
-    services.mysql.ensureUsers = optional (config.services.mysql.enable && cfg.config.mysql_dump_host == "localhost") {
-      name = user;
-      ensurePermissions = { "*.*" = "SELECT, SHOW VIEW, TRIGGER, LOCK TABLES"; };
-    };
+    services.mysql.statements =
+      let
+        unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+      in optionalString (config.services.mysql.enable && cfg.config.mysql_dump_host == "localhost") ''
+        create user if not exists '${user}'@'localhost' identified with ${unix_socket};
+        grant select, show view, trigger, lock tables on *.* to '${user}'@'localhost';
+      '';
 
   };
 }
diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index 0cad09927b2f..a3d442dde031 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -570,12 +570,14 @@ in
     services.mysql = optionalAttrs mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';
     };
 
     services.postgresql = optionalAttrs pgsqlLocal {
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index f8bcedc94fe2..b7adf50f3c08 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -347,13 +347,14 @@ in
     services.mysql = optionalAttrs (useMysql && cfg.database.createDatabase) {
       enable = mkDefault true;
       package = mkDefault pkgs.mariadb;
-
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';
     };
 
     systemd.tmpfiles.rules = [
diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 0e71cf925692..64a2517797a9 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -246,12 +246,14 @@ in
     services.mysql = mkIf mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';
     };
 
     services.postgresql = mkIf pgsqlLocal {
diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index d9d34b7fac9b..eb09c76e0a68 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -213,11 +213,14 @@ in {
       mysql = lib.mkIf cfg.database.createLocally {
         enable = true;
         package = lib.mkDefault pkgs.mariadb;
-        ensureDatabases = [ cfg.database.name ];
-        ensureUsers = [{
-          name = cfg.database.username;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }];
+        statements =
+          let
+            unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+          in ''
+            create database if not exists `${cfg.database.name}`;
+            create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+            grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+          '';
       };
 
       nginx = lib.mkIf useNginx {
diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
index 9d214469c3b3..2f43f3cb47d4 100644
--- a/nixos/modules/services/monitoring/zabbix-proxy.nix
+++ b/nixos/modules/services/monitoring/zabbix-proxy.nix
@@ -220,12 +220,14 @@ in
     services.mysql = optionalAttrs mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';
     };
 
     services.postgresql = optionalAttrs pgsqlLocal {
diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
index b4e4378ce1e7..54005638397c 100644
--- a/nixos/modules/services/monitoring/zabbix-server.nix
+++ b/nixos/modules/services/monitoring/zabbix-server.nix
@@ -211,12 +211,14 @@ in
     services.mysql = optionalAttrs mysqlLocal {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      statements =
+        let
+          unix_socket = if (lib.getName mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';      
     };
 
     services.postgresql = optionalAttrs pgsqlLocal {
diff --git a/nixos/modules/services/web-apps/engelsystem.nix b/nixos/modules/services/web-apps/engelsystem.nix
index 899582a20304..9ad666fb8a85 100644
--- a/nixos/modules/services/web-apps/engelsystem.nix
+++ b/nixos/modules/services/web-apps/engelsystem.nix
@@ -90,11 +90,14 @@ in {
     services.mysql = mkIf cfg.createDatabase {
       enable = true;
       package = mkDefault pkgs.mysql;
-      ensureUsers = [{
-        name = "engelsystem";
-        ensurePermissions = { "engelsystem.*" = "ALL PRIVILEGES"; };
-      }];
-      ensureDatabases = [ "engelsystem" ];
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `engelsystem`;
+          create user if not exists 'engelsystem'@'localhost' identified with ${unix_socket};
+          grant all privileges on `engelsystem`.* to 'engelsystem'@'localhost';
+        '';
     };
 
     environment.etc."engelsystem/config.php".source =
diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 56265e80957e..e925bd53b613 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -188,14 +188,14 @@ in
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
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant select, create, insert, update, delete, alter, drop, index on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';
     };
 
     services.phpfpm.pools.limesurvey = {
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 0a5b6047bb58..b66e21e91e63 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -375,12 +375,14 @@ in
     services.mysql = mkIf cfg.database.createLocally {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = [ cfg.database.name ];
-      ensureUsers = [
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ];
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';
     };
 
     services.phpfpm.pools.mediawiki = {
diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
index f45eaa24d544..0f9284259d2b 100644
--- a/nixos/modules/services/web-apps/moodle.nix
+++ b/nixos/modules/services/web-apps/moodle.nix
@@ -203,14 +203,14 @@ in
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
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant select, insert, update, delete, create, create temporary tables, drop, index, alter on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '';
     };
 
     services.postgresql = mkIf pgsqlLocal {
diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 2ea9537b93de..8df63a6d2bd9 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -647,15 +647,14 @@ let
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
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.user}'@'localhost';
+        '';
     };
 
     services.postgresql = mkIf pgsqlLocal {
diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 5fbe53221ae8..cf6542f0dd61 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -277,12 +277,14 @@ in
     services.mysql = mkIf (any (v: v.database.createLocally) (attrValues eachSite)) {
       enable = true;
       package = mkDefault pkgs.mariadb;
-      ensureDatabases = mapAttrsToList (hostName: cfg: cfg.database.name) eachSite;
-      ensureUsers = mapAttrsToList (hostName: cfg:
-        { name = cfg.database.user;
-          ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
-        }
-      ) eachSite;
+      statements =
+        let
+          unix_socket = if (lib.getName config.services.mysql.package == "mariadb-server") then "unix_socket" else "auth_socket";
+        in mapAttrsToList (hostName: cfg: ''
+          create database if not exists `${cfg.database.name}`;
+          create user if not exists '${cfg.database.user}'@'localhost' identified with ${unix_socket};
+          grant all privileges on `${cfg.database.name}`.* to '${cfg.database.user}'@'localhost';
+        '');
     };
 
     services.phpfpm.pools = mapAttrs' (hostName: cfg: (
diff --git a/nixos/tests/mysql/mariadb-galera-mariabackup.nix b/nixos/tests/mysql/mariadb-galera-mariabackup.nix
index cae55878060c..65ffc78505a5 100644
--- a/nixos/tests/mysql/mariadb-galera-mariabackup.nix
+++ b/nixos/tests/mysql/mariadb-galera-mariabackup.nix
@@ -38,14 +38,10 @@ in {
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
+        statements = ''
+          CREATE DATABASE IF NOT EXISTS `testdb`;
+          CREATE USER IF NOT EXISTS 'testuser'@'localhost' IDENTIFIED WITH unix_socket;
+          GRANT ALL PRIVILEGES ON `testdb`.* TO 'testuser'@'localhost';
           GRANT ALL PRIVILEGES ON *.* TO 'check_repl'@'localhost' IDENTIFIED BY 'check_pass' WITH GRANT OPTION;
           FLUSH PRIVILEGES;
         '';
diff --git a/nixos/tests/mysql/mariadb-galera-rsync.nix b/nixos/tests/mysql/mariadb-galera-rsync.nix
index 4318efae8a93..82de73b57123 100644
--- a/nixos/tests/mysql/mariadb-galera-rsync.nix
+++ b/nixos/tests/mysql/mariadb-galera-rsync.nix
@@ -38,13 +38,11 @@ in {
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
+        statements = ''
+          CREATE DATABASE IF NOT EXISTS `testdb`;
+          CREATE USER IF NOT EXISTS 'testuser'@'localhost' IDENTIFIED WITH unix_socket;
+          GRANT ALL PRIVILEGES ON `testdb`.* TO 'testuser'@'localhost';
+        '';
         settings = {
           mysqld = {
             bind_address = "0.0.0.0";
diff --git a/nixos/tests/mysql/mysql-autobackup.nix b/nixos/tests/mysql/mysql-autobackup.nix
index 65576e52a537..76d3a6996657 100644
--- a/nixos/tests/mysql/mysql-autobackup.nix
+++ b/nixos/tests/mysql/mysql-autobackup.nix
@@ -9,8 +9,11 @@ import ./../make-test-python.nix ({ pkgs, lib, ... }:
     {
       services.mysql.enable = true;
       services.mysql.package = pkgs.mysql;
-      services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
-
+      services.mysql.statements = ''
+        create database if not exists `testdb`;
+        use `testdb`;
+        ${builtins.readFile ./testdb.sql}
+      '';
       services.automysqlbackup.enable = true;
     };
 
diff --git a/nixos/tests/mysql/mysql-backup.nix b/nixos/tests/mysql/mysql-backup.nix
index c4c1079a8a64..545647ed0f1b 100644
--- a/nixos/tests/mysql/mysql-backup.nix
+++ b/nixos/tests/mysql/mysql-backup.nix
@@ -9,8 +9,12 @@ import ./../make-test-python.nix ({ pkgs, ... } : {
     master = { pkgs, ... }: {
       services.mysql = {
         enable = true;
-        initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
         package = pkgs.mysql;
+        statements = ''
+          create database if not exists `testdb`;
+          use `testdb`;
+          ${builtins.readFile ./testdb.sql}
+        '';
       };
 
       services.mysqlBackup = {
diff --git a/nixos/tests/mysql/mysql-replication.nix b/nixos/tests/mysql/mysql-replication.nix
index b5e003250193..ee5d99a75297 100644
--- a/nixos/tests/mysql/mysql-replication.nix
+++ b/nixos/tests/mysql/mysql-replication.nix
@@ -22,7 +22,11 @@ in
         services.mysql.replication.slaveHost = "%";
         services.mysql.replication.masterUser = replicateUser;
         services.mysql.replication.masterPassword = replicatePassword;
-        services.mysql.initialDatabases = [ { name = "testdb"; schema = ./testdb.sql; } ];
+        services.mysql.statements = ''
+          create database if not exists `testdb`;
+          use `testdb`;
+          ${builtins.readFile ./testdb.sql}
+        '';
         networking.firewall.allowedTCPPorts = [ 3306 ];
       };
 
