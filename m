From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nextcloud: remove duplicate php.ini entries
Date: Mon, 11 Jan 2021 17:15:48 +0000
Message-ID: <109035.patch.f72c123b6e94@nixpkgs.nixlore.dev>
In-Reply-To: <109035@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035/commits/f72c123b6e94a7af1f2ed7e3391b8f786773582d
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 448522ad5e88..a2d6d48fd40a 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -11,7 +11,7 @@ let
       enabled
       ++ (with all; [ apcu redis memcached imagick ]) # Necessary for vanilla nextcloud
       ++ cfg.phpExtraExtensions all; # Enabled by user
-    extraConfig = phpOptionsStr;
+    extraConfig = toKeyValue phpOptions;
   };
 
   toKeyValue = generators.toKeyValue {
@@ -23,7 +23,6 @@ let
     post_max_size = cfg.maxUploadSize;
     memory_limit = cfg.maxUploadSize;
   } // cfg.phpOptions;
-  phpOptionsStr = toKeyValue phpOptions;
 
   occ = pkgs.writeScriptBin "nextcloud-occ" ''
     #! ${pkgs.runtimeShell}
@@ -522,7 +521,6 @@ in {
         pools.nextcloud = {
           user = "nextcloud";
           group = "nextcloud";
-          phpOptions = phpOptionsStr;
           phpPackage = phpPackage;
           phpEnv = {
             NEXTCLOUD_CONFIG_DIR = "${cfg.home}/config";
