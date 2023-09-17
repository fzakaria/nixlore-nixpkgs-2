From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/dolphin: limit QT_STYLE_OVERRIDE scope
Date: Sun, 17 Sep 2023 13:08:26 +0000
Message-ID: <255675.patch.dd2ea7551bc2@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/dd2ea7551bc292d92bdfcba9f24cee9b074246e8
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dolphin.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index fbc1e52dd0d4..ebd6f89f4781 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -4,6 +4,12 @@ with lib;
 
 let
   cfg = config.programs.dolphin;
+
+  # This is needed to select the Breeze theme
+  dolphin-stylized = pkgs.writeShellScriptBin "dolphin" ''
+    export QT_STYLE_OVERRIDE="${cfg.style}"
+    exec ${pkgs.libsForQt5.dolphin}/bin/dolphin
+  '';
 in
 {
   meta.maintainers = with maintainers; [ MakiseKurisu ];
@@ -17,6 +23,13 @@ in
       of Dolphin in a normal KDE Plasma setup
     '');
 
+    style = mkOption {
+      type = types.str;
+      default = "breeze";
+      example = "breeze";
+      description = mdDoc "Set the style for Dolphin.";
+    };
+
     extraPackages = mkOption {
       type = with types; listOf package;
       default = with pkgs.libsForQt5; [
@@ -58,13 +71,8 @@ in
         "/share/konsole"
       ];
 
-      # This is needed to select the Breeze theme
-      variables = {
-        QT_STYLE_OVERRIDE = "breeze";
-      };
-
-      systemPackages = with pkgs.libsForQt5; [
-        dolphin
+      systemPackages = with pkgs; with libsForQt5; [
+        dolphin-stylized
         konsole # for terminal panel
         breeze-qt5 # for theme
         breeze-icons # for icons
