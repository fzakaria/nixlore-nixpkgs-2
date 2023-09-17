From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixos/dolphin: add extraPackages
Date: Sun, 17 Sep 2023 13:08:23 +0000
Message-ID: <255675.patch.b8f93e7786c5@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/b8f93e7786c53a8755af4208fb162d54a8b4df8f
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dolphin.nix | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index cd0f51595cbb..89130462a394 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -2,6 +2,9 @@
 
 with lib;
 
+let
+  cfg = config.programs.dolphin;
+in
 {
   meta.maintainers = with maintainers; [ MakiseKurisu ];
 
@@ -13,10 +16,31 @@ with lib;
       This option will install additional depencencies to mimic the experience
       of Dolphin in a normal KDE Plasma setup
     '');
+
+    extraPackages = mkOption {
+      type = with types; listOf package;
+      default = with pkgs.libsForQt5; [];
+      defaultText = literalExpression ''
+        with pkgs.libsForQt5; [];
+      '';
+      description = lib.mdDoc ''
+        Extra packages that enhance Dolphin's functionality.
+
+        This option reduces the clutter in environment.systemPackages, and also
+        serves as the documentation for possible optional packages.
+      '';
+      example = literalExpression ''
+        with pkgs.libsForQt5; [
+          dolphin-plugins
+          kio-extras
+          kdegraphics-thumbnailers
+        ];
+      '';
+    };
   };
 
   # implementation
-  config = mkIf config.programs.dolphin.enable {
+  config = mkIf cfg.enable {
 
     environment = {
 
@@ -35,7 +59,7 @@ with lib;
         konsole # for terminal panel
         breeze-qt5 # for theme
         breeze-icons # for icons
-      ];
+      ] ++ cfg.extraPackages;
     };
 
     services = {
