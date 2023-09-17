From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/dolphin: update default for extraPackages
Date: Sun, 17 Sep 2023 13:08:24 +0000
Message-ID: <255675.patch.00fc7411bd34@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/00fc7411bd34f750e04c4a68e334f6c1114fafbc
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dolphin.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index 89130462a394..af476d7693b2 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -19,15 +19,23 @@ in
 
     extraPackages = mkOption {
       type = with types; listOf package;
-      default = with pkgs.libsForQt5; [];
+      default = with pkgs.libsForQt5; [
+        dolphin-plugins
+        kio-extras
+        kdegraphics-thumbnailers
+      ];
       defaultText = literalExpression ''
-        with pkgs.libsForQt5; [];
+        with pkgs.libsForQt5; [
+          dolphin-plugins
+          kio-extras
+          kdegraphics-thumbnailers
+        ];
       '';
       description = lib.mdDoc ''
         Extra packages that enhance Dolphin's functionality.
 
-        This option reduces the clutter in environment.systemPackages, and also
-        serves as the documentation for possible optional packages.
+        These packages are not strictly needed to resolve any UI inconsistency,
+        but are nice to have in most cases.
       '';
       example = literalExpression ''
         with pkgs.libsForQt5; [
