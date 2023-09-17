From: =?utf-8?q?=E7=89=A7=E7=80=AC=E7=B4=85=E8=8E=89=E6=A0=96?= <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Apply suggestions from code review
Date: Sun, 17 Sep 2023 13:08:28 +0000
Message-ID: <255675.patch.14ea361f6dea@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/14ea361f6dea9a169429576ae1d2ce71a2b78cfa
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/programs/dolphin.nix | 33 +++++++-----------------------
 1 file changed, 7 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index 4f3509b62e27..f32738ce53bc 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -5,10 +5,10 @@ with lib;
 let
   cfg = config.programs.dolphin;
 
-  # This is needed to select the Breeze theme
+  # This is needed to select the custom theme
   dolphin-stylized = pkgs.writeShellScriptBin "dolphin" ''
     export QT_STYLE_OVERRIDE="${cfg.style}"
-    exec ${pkgs.libsForQt5.dolphin}/bin/dolphin
+    exec -a ${lib.getExe pkgs.libsForQt5.dolphin}
   '';
 in
 {
@@ -26,7 +26,6 @@ in
     style = mkOption {
       type = types.str;
       default = "breeze";
-      example = "breeze";
       description = mdDoc ''
         Set the style for Dolphin.
 
@@ -51,12 +50,6 @@ in
 
         This option should be used with `style` together.
       '';
-      example = literalExpression ''
-        with pkgs.libsForQt5; [
-          breeze-qt5
-          breeze-icons
-        ];
-      '';
     };
 
     extraPackages = mkOption {
@@ -80,36 +73,24 @@ in
         but add useful features such as thumbnails, network/device filesystem
         access, and similar.
       '';
-      example = literalExpression ''
-        with pkgs.libsForQt5; [
-          dolphin-plugins
-          kio-extras
-          kdegraphics-thumbnailers
-        ];
-      '';
     };
   };
 
-  # implementation
   config = mkIf cfg.enable {
-
     environment = {
-
       # This is needed to have Konsole colorscheme files available in Dolphin
       pathsToLink = [
         "/share/konsole"
       ];
 
-      systemPackages = with pkgs; with libsForQt5; [
-        dolphin-stylized
-        konsole # for terminal panel
+      systemPackages = [
+        pkgs.dolphin-stylized
+        libsForQt5.konsole # for terminal panel
       ] ++ cfg.extraPackages
       ++ cfg.stylePackages;
     };
 
-    services = {
-      udisks2.enable = true; # for mounting hard drives
-    };
-
+    # for mounting hard drives
+    services.udisks2.enable = true;
   };
 }
