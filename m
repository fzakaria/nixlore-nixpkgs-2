From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n: add option for character set
Date: Wed, 31 Aug 2022 06:52:52 +0000
Message-ID: <189075.patch.cd7f685dc88b@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075/commits/cd7f685dc88b552414bac09003c3a16ccac7c665
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/console.nix |  2 +-
 nixos/modules/config/i18n.nix    | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 1f8f80a554d0..bfc81cf64fef 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -8,7 +8,7 @@ let
 
   makeColor = i: concatMapStringsSep "," (x: "0x" + substring (2*i) 2 x);
 
-  isUnicode = hasSuffix "UTF-8" (toUpper config.i18n.defaultLocale);
+  isUnicode = config.i18n.defaultCharacterSet == "UTF-8";
 
   optimizedKeymap = pkgs.runCommand "keymap" {
     nativeBuildInputs = [ pkgs.buildPackages.kbd ];
diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index f73f10f0f369..61bcd690c188 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -40,6 +40,24 @@ with lib;
         '';
       };
 
+      defaultCharacterSet = mkOption {
+        type = types.str;
+        default = lib.last (builtins.split "\\." (
+          builtins.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] config.i18n.defaultLocale
+        ));
+        defaultText = literalExpression ''
+          lib.last (builtins.split "\\." (
+            builtins.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] config.i18n.defaultLocale
+          ))
+        '';
+        example = "UTF-8";
+        description = lib.mdDoc ''
+          The default character set. This only needs to be set if
+          {option}`i18n.defaultLocale` does not contain a character set,
+          for example `eo`.
+        '';
+      };
+
       extraLocaleSettings = mkOption {
         type = types.attrsOf types.str;
         default = {};
