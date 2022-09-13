From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/pixelfed: move env attributes referencing cfg out of mkOption
Date: Tue, 13 Sep 2022 17:03:34 +0000
Message-ID: <191092.patch.2799ee4baf92@nixpkgs.nixlore.dev>
In-Reply-To: <191092@nixpkgs.nixlore.dev>
References: <191092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191092/commits/2799ee4baf9218ec9e9985b45f47aee0bb9b22b4
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pixelfed.nix | 21 ++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 62692a1ed333..10ca6ec9551a 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -3,6 +3,7 @@
 with lib;
 
 let
+
   cfg = config.services.pixelfed;
   opt = options.services.pixelfed;
 
@@ -11,19 +12,26 @@ let
 
   configFile = pkgs.writeTextFile {
     name = "env";
-    text = cfg.envFile;
+    text = cfg.envFile + ''
+    APP_KEY = ${cfg.appKey}
+    DB_CONNECTION=${cfg.database.type}
+    DB_HOST=${cfg.database.host}
+    DB_PORT= ${toString cfg.database.port}
+    DB_DATABASE=${cfg.database.name}
+    DB_USERNAME=${cfg.database.user}
+    DB_PASSWORD=${cfg.database.password}
+    '';
   };
 
 in {
   options.services = {
     pixelfed = {
-      enable = mkEnableOption (lib.mdDoc "pixelfed");
+      enable = mkEnableOption "the pixelfed service";
 
       envFile = mkOption {
         type = types.str;
         description = lib.mdDoc "Pixelfed .env file used to configure the application";
         default = ''
-        APP_KEY = ${cfg.appKey}
         APP_NAME=Pixelfed
         APP_ENV=production
         APP_DEBUG=true
@@ -48,13 +56,6 @@ in {
         SESSION_DOMAIN=127.0.0.1
         TRUST_PROXIES=*
 
-        # Database Configuration
-        DB_CONNECTION=${cfg.database.type}
-        DB_HOST=${cfg.database.host}
-        DB_PORT= ${toString cfg.database.port}
-        DB_DATABASE=${cfg.database.name}
-        DB_USERNAME=${cfg.database.user}
-        DB_PASSWORD=${cfg.database.password}
 
         # Redis Configuration
         REDIS_CLIENT=predis
