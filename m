From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwd: Make predictable link naming policy disabling configurable
Date: Wed, 28 Jul 2021 19:16:31 +0000
Message-ID: <131859.patch.fdca375160a7@nixpkgs.nixlore.dev>
In-Reply-To: <131859@nixpkgs.nixlore.dev>
References: <131859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131859/commits/fdca375160a7b6c281107f000ca4604eb257a911
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/iwd.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index 8835f7f9372d..629bca36a7c3 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -10,6 +10,14 @@ in {
   options.networking.wireless.iwd = {
     enable = mkEnableOption "iwd";
 
+    # https://github.com/NixOS/nixpkgs/issues/110898
+    enableLinkPolicy = mkOption {
+      default = true;
+      description = "Whether to enable iwd's link policy to disable predictable interface naming scheme";
+      example = true;
+      type = types.bool;
+    };
+
     settings = mkOption {
       type = ini.type;
       default = { };
@@ -30,7 +38,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = mkIf cfg.enable ({
     assertions = [{
       assertion = !config.networking.wireless.enable;
       message = ''
@@ -47,16 +55,16 @@ in {
 
     systemd.packages = [ pkgs.iwd ];
 
-    systemd.network.links."80-iwd" = {
-      matchConfig.Type = "wlan";
-      linkConfig.NamePolicy = "keep kernel";
-    };
-
     systemd.services.iwd = {
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ configFile ];
     };
-  };
+  } // optionalAttrs cfg.enableLinkPolicy {
+    systemd.network.links."80-iwd" = {
+      matchConfig.Type = "wlan";
+      linkConfig.NamePolicy = "keep kernel";
+    };
+  });
 
   meta.maintainers = with lib.maintainers; [ mic92 dtzWill ];
 }
