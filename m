From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Fri, 02 Sep 2022 11:57:35 +0000
Message-ID: <189075.c1235413014@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#issuecomment-1235413014
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As that might be easier to reason about, here's the effective diff of 4d6a9a0ba12c03382940eb3fa7dc086a459423b7 (from #183904) & ef6dd14be4d03a59fe8c67d2b97fda35b9854919 (this PR) combined:

```diff
diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 94c1c0514f9..061e144182c 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -8,10 +8,10 @@ let
 
   makeColor = i: concatMapStringsSep "," (x: "0x" + substring (2*i) 2 x);
 
-  isUnicode = hasSuffix "UTF-8" (toUpper config.i18n.defaultLocale);
+  isUnicode = config.i18n.defaultCharacterSet == "UTF-8";
 
   optimizedKeymap = pkgs.runCommand "keymap" {
-    nativeBuildInputs = [ pkgs.buildPackages.kbd ];
+    nativeBuildInputs = with pkgs.buildPackages; [ kbd ];
     LOADKEYS_KEYMAP_PATH = "${consoleEnv pkgs.kbd}/share/keymaps/**";
     preferLocalBuild = true;
   } ''
@@ -130,7 +130,7 @@ in
     })
 
     (mkIf setVconsole (mkMerge [
-      { environment.systemPackages = [ pkgs.kbd ];
+      { environment.systemPackages = with pkgs; [ kbd ];
 
         # Let systemd-vconsole-setup.service do the work of setting up the
         # virtual consoles.
diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index b78e6784885..42e2b640332 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -40,6 +40,22 @@ with lib;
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
+          The default character set.
+        '';
+      };
+
       extraLocaleSettings = mkOption {
         type = types.attrsOf types.str;
         default = {};

```
