From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs.formats: apply lib.generators.toINIWithGlobalSection with flag
Date: Thu, 17 Nov 2022 00:32:02 +0000
Message-ID: <201569.patch.1b4310d574b9@nixpkgs.nixlore.dev>
In-Reply-To: <201569@nixpkgs.nixlore.dev>
References: <201569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201569/commits/1b4310d574b99b8f4dbc3908d1075e5da664c803
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 13aada3681f7..b338c83a658a 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -92,6 +92,8 @@ rec {
     # Alternative to listsAsDuplicateKeys, converts list to non-list
     # listToValue :: [IniAtom] -> IniAtom
     listToValue ? null,
+    # Whether to use toINI or toINIWithGlobalSection
+    withGlobalSection ? false,
     ...
     }@args:
     assert !listsAsDuplicateKeys || listToValue == null;
@@ -120,18 +122,33 @@ rec {
         else
           singleIniAtom;
 
-    in attrsOf (attrsOf iniAtom);
+      iniAttrs = attrsOf iniAtom;
+
+      iniSubModuleWithGlobal = submodule {
+        options = {
+          sections = lib.mkOption { type = attrsOf iniAttrs; };
+          globalSection = lib.mkOption { type = iniAttrs; };
+        };
+      };
+
+    in if withGlobalSection then iniSubModuleWithGlobal else attrsOf iniAttrs;
 
     generate = name: value:
       let
+        transformLists = lib.mapAttrs (key: val: if lib.isList val then listToValue val else val);
         transformedValue =
           if listToValue != null
           then
-            lib.mapAttrs (section: lib.mapAttrs (key: val:
-              if lib.isList val then listToValue val else val
-            )) value
+            if withGlobalSection then
+              value // {
+                sections = lib.mapAttrs (section: transformLists) value.sections;
+                globalSection = transformLists value.globalSection;
+              }
+            else
+              lib.mapAttrs (section: transformLists) value
           else value;
-      in pkgs.writeText name (lib.generators.toINI (removeAttrs args ["listToValue"]) transformedValue);
+        generator = with lib.generators; if withGlobalSection then toINIWithGlobalSection else toINI;
+      in pkgs.writeText name (generator (removeAttrs args [ "withGlobalSection" "listToValue" ]) transformedValue);
 
   };
 
