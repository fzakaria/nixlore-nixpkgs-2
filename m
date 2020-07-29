From: "syberant" <sybrand@neuralcoding.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dwm: add option package Allows specifying a modified dwm package.
Date: Wed, 29 Jul 2020 17:17:42 +0000
Message-ID: <94185.patch.180cedfd2e1c@nixpkgs.nixlore.dev>
In-Reply-To: <94185@nixpkgs.nixlore.dev>
References: <94185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94185/commits/180cedfd2e1c5617612c8df61088ce244dbc76f8
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/dwm.nix      | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
index 7777913ce1e6..938713c61a9e 100644
--- a/nixos/modules/services/x11/window-managers/dwm.nix
+++ b/nixos/modules/services/x11/window-managers/dwm.nix
@@ -13,7 +13,23 @@ in
   ###### interface
 
   options = {
-    services.xserver.windowManager.dwm.enable = mkEnableOption "dwm";
+    services.xserver.windowManager.dwm = {
+      enable = mkEnableOption "dwm";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.dwm;
+        example = ''
+          pkgs.dwm.override {
+            patches = [
+              my_patch_1
+              my_patch_2
+            ];
+          }
+        '';
+        description = "dwm package to use.";
+      };
+    };
   };
 
 
@@ -30,7 +46,7 @@ in
           '';
       };
 
-    environment.systemPackages = [ pkgs.dwm ];
+    environment.systemPackages = [ cfg.package ];
 
   };
 
