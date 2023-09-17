From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] HACK: add preliminary kate support
Date: Sun, 17 Sep 2023 13:08:32 +0000
Message-ID: <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/16b907f242b5396c809439dd4dea788a4f607487
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dolphin.nix | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index 81b7cc05ba6e..5832af54e884 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -6,12 +6,12 @@ let
   cfg = config.programs.dolphin;
 
   dolphin-stylized = pkgs.libsForQt5.dolphin.overrideAttrs (finalAttrs: previousAttrs: {
-    buildInputs = (previousAttrs.buildInputs or []) ++ [
+    buildInputs = (previousAttrs.buildInputs or [ ]) ++ [
       pkgs.libsForQt5.konsole # for terminal panel
     ] ++ cfg.extraPackages
-    ++ cfg.stylePackages;
+      ++ cfg.stylePackages;
 
-    nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
+    nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
       pkgs.makeBinaryWrapper
     ];
 
@@ -20,6 +20,22 @@ let
       wrapProgram $out/bin/dolphin --set-default QT_STYLE_OVERRIDE "${cfg.style}"
     '';
   });
+
+  kate-stylized = pkgs.libsForQt5.kate.overrideAttrs (finalAttrs: previousAttrs: {
+    buildInputs = (previousAttrs.buildInputs or [ ]) ++ [
+      pkgs.libsForQt5.konsole # for terminal panel
+    ] ++ cfg.extraPackages
+      ++ cfg.stylePackages;
+
+    nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
+      pkgs.makeBinaryWrapper
+    ];
+
+    # This is needed to select the custom theme
+    postInstall = ''
+      wrapProgram $out/bin/kate --set-default QT_STYLE_OVERRIDE "${cfg.style}"
+    '';
+  });
 in
 {
   meta.maintainers = with maintainers; [ MakiseKurisu ];
@@ -46,8 +62,8 @@ in
     stylePackages = mkOption {
       type = with types; listOf package;
       default = with pkgs.libsForQt5; [
-          breeze-qt5
-          breeze-icons
+        breeze-qt5
+        breeze-icons
       ];
       defaultText = literalExpression ''
         with pkgs.libsForQt5; [
@@ -90,6 +106,7 @@ in
 
     environment.systemPackages = [
       dolphin-stylized
+      kate-stylized
     ];
 
     # for mounting hard drives
