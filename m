From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/dolphin: add stylePackages option
Date: Sun, 17 Sep 2023 13:08:27 +0000
Message-ID: <255675.patch.17aecbcc3e70@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675/commits/17aecbcc3e700bcb958a9413de3bea8e851b0218
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dolphin.nix | 36 ++++++++++++++++++++++++++----
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
index ebd6f89f4781..4f3509b62e27 100644
--- a/nixos/modules/programs/dolphin.nix
+++ b/nixos/modules/programs/dolphin.nix
@@ -27,7 +27,36 @@ in
       type = types.str;
       default = "breeze";
       example = "breeze";
-      description = mdDoc "Set the style for Dolphin.";
+      description = mdDoc ''
+        Set the style for Dolphin.
+
+        This option should be used with `stylePackages` together.
+      '';
+    };
+
+    stylePackages = mkOption {
+      type = with types; listOf package;
+      default = with pkgs.libsForQt5; [
+          breeze-qt5
+          breeze-icons
+      ];
+      defaultText = literalExpression ''
+        with pkgs.libsForQt5; [
+          breeze-qt5
+          breeze-icons
+        ];
+      '';
+      description = mdDoc ''
+        Style packages for Dolphin.
+
+        This option should be used with `style` together.
+      '';
+      example = literalExpression ''
+        with pkgs.libsForQt5; [
+          breeze-qt5
+          breeze-icons
+        ];
+      '';
     };
 
     extraPackages = mkOption {
@@ -74,9 +103,8 @@ in
       systemPackages = with pkgs; with libsForQt5; [
         dolphin-stylized
         konsole # for terminal panel
-        breeze-qt5 # for theme
-        breeze-icons # for icons
-      ] ++ cfg.extraPackages;
+      ] ++ cfg.extraPackages
+      ++ cfg.stylePackages;
     };
 
     services = {
