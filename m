From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/searx: add enableRedis option
Date: Wed, 28 Jun 2023 19:10:43 +0000
Message-ID: <240395.patch.777777704819@nixpkgs.nixlore.dev>
In-Reply-To: <240395@nixpkgs.nixlore.dev>
References: <240395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240395/commits/7777777048193c8fc304bee71d4ac65cbdf2f6be
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/searx.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index ea923e6c47a6..68cd2b6abbc2 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -109,6 +109,14 @@ in
 
       package = mkPackageOption pkgs "searx" { };
 
+      enableRedis = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Wether to enable redis which is required for eg. the limiter component.
+        '';
+      };
+
       runInUwsgi = mkOption {
         type = types.bool;
         default = false;
@@ -148,6 +156,11 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
+    redis.servers.searx = lib.mkIf config.services.searx.enableRedis {
+      enable = true;
+      user = "searx";
+    };
+
     users.users.searx =
       { description = "Searx daemon user";
         group = "searx";
@@ -194,6 +207,8 @@ in
     services.searx.settings = {
       # merge NixOS settings with defaults settings.yml
       use_default_settings = mkDefault true;
+    } // lib.optionalAttrs cfg.enableRedis {
+      redis.url = "unix://${config.services.redis.servers.searx.unixSocket}";
     };
 
     services.uwsgi = mkIf (cfg.runInUwsgi) {
