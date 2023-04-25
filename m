From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Tue, 25 Apr 2023 00:50:04 +0000
Message-ID: <228051.patch.abc9ece82eef@nixpkgs.nixlore.dev>
In-Reply-To: <228051@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051/commits/abc9ece82eef728f6dad46053ff0285a58ad783d
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix       | 20 ++++++---
 pkgs/pkgs-lib/tests/formats.nix | 72 +++++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+), 5 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 3a47d3dc849c..15c1e674f5a7 100644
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
@@ -120,18 +122,26 @@ rec {
         else
           singleIniAtom;
 
-    in attrsOf (attrsOf iniAtom);
+    in
+      if withGlobalSection then attrsOf (attrsOf (either iniAtom (attrsOf iniAtom)))
+      else attrsOf (attrsOf iniAtom);
 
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
 
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 80df247f7b6a..e8e9793d60db 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -147,6 +147,78 @@ in runBuildTests {
     '';
   };
 
+  testIniWithGlobalSection = {
+    drv = evalFormat formats.ini { withGlobalSection = true; } {
+      globalSection.xyzzy = true;
+      sections.foo = {
+        bool = true;
+        float = 3.14159;
+      };
+    };
+    expected = ''
+      xyzzy=true
+
+      [foo]
+      bool=true
+      float=3.141590
+    '';
+  };
+
+  testIniWithGlobalSectionListToValue = {
+    drv = evalFormat formats.ini {
+      withGlobalSection = true;
+      listToValue = concatMapStringsSep ", " (generators.mkValueStringDefault {});
+    } {
+      globalSection = {
+        xyzzy = true;
+        bar = [ null true "test" 1.2 10 ];
+      };
+      sections.foo = {
+        bool = true;
+        float = 3.14159;
+        baz = [ 0 0.1 null ];
+      };
+    };
+    expected = ''
+      bar=null, true, test, 1.200000, 10
+      xyzzy=true
+
+      [foo]
+      baz=0, 0.100000, null
+      bool=true
+      float=3.141590
+    '';
+  };
+
+  testIniWithGlobalSectionDuplicateKeys = {
+    drv = evalFormat formats.ini { withGlobalSection = true; listsAsDuplicateKeys = true; } {
+      globalSection = {
+        xyzzy = true;
+        bar = [ null true "test" 1.2 10 ];
+      };
+      sections.foo = {
+        bool = true;
+        float = 3.14159;
+        baz = [ 0 0.1 null ];
+      };
+    };
+    expected = ''
+      bar=null
+      bar=true
+      bar=test
+      bar=1.200000
+      bar=10
+      xyzzy=true
+
+      [foo]
+      baz=0
+      baz=0.100000
+      baz=null
+      bool=true
+      float=3.141590
+    '';
+  };
+
   testKeyValueAtoms = {
     drv = evalFormat formats.keyValue {} {
       bool = true;
