From: "offbyone" <offbyone@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nextcloud: Add support for PostgeSQL in database.createLocally
Date: Fri, 07 Apr 2023 18:29:23 +0000
Message-ID: <225196.patch.3c14aeb6dcd8@nixpkgs.nixlore.dev>
In-Reply-To: <225196@nixpkgs.nixlore.dev>
References: <225196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225196/commits/3c14aeb6dcd8102948dbc18a5fc1e67f3bee9f5c
X-GitHub-Login: offby0point5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 76a0172747ff..bfb53f1268e4 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -733,8 +733,8 @@ in {
     }
 
     { assertions = [
-      { assertion = cfg.database.createLocally -> cfg.config.dbtype == "mysql";
-        message = ''services.nextcloud.config.dbtype must be set to mysql if services.nextcloud.database.createLocally is set to true.'';
+      { assertion = cfg.database.createLocally -> lib.elem cfg.config.dbtype [ "pgsql" "mysql" ];
+        message = "services.nextcloud.config.dbtype must be `pgsql` or `mysql` if services.nextcloud.database.createLocally is enabled";
       }
     ]; }
 
@@ -1003,7 +1003,7 @@ in {
 
       environment.systemPackages = [ occ ];
 
-      services.mysql = lib.mkIf cfg.database.createLocally {
+      services.mysql = lib.mkIf (cfg.database.createLocally && cfg.config.dbtype == "mysql") {
         enable = true;
         package = lib.mkDefault pkgs.mariadb;
         ensureDatabases = [ cfg.config.dbname ];
@@ -1021,6 +1021,15 @@ in {
         '';
       };
 
+      services.postgresql = lib.mkIf (cfg.database.createLocally && cfg.config.dbtype == "pgsql") {
+        enable = true;
+        ensureDatabases = [ cfg.config.dbname ];
+        ensureUsers = [{
+          name = cfg.config.dbuser;
+          ensurePermissions = { "DATABASE ${cfg.config.dbname}" = "ALL PRIVILEGES"; };
+        }];
+      };
+
       services.nginx.enable = mkDefault true;
 
       services.nginx.virtualHosts.${cfg.hostName} = {
