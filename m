From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib.formats: consistent comment support
Date: Mon, 03 Apr 2023 10:19:23 +0000
Message-ID: <224456.patch.3a7967dfa1f4@nixpkgs.nixlore.dev>
In-Reply-To: <224456@nixpkgs.nixlore.dev>
References: <224456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224456/commits/3a7967dfa1f4cd44499efdea699375f5d14237a6
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix                     | 61 +++++++++++++++----
 .../formats/java-properties/default.nix       |  2 +-
 pkgs/pkgs-lib/tests/formats.nix               | 30 ++++++++-
 3 files changed, 79 insertions(+), 14 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 13aada3681f7..fe77e5529be1 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1,4 +1,9 @@
 { lib, pkgs }:
+let
+  # Utility function to add a given prefix for each line of a comment string,
+  # for languages that don't have actual multi-line comments.
+  addCommentPrefix = prefix: comment: lib.concatLines (map (l: "${prefix} ${l}") (lib.splitString "\n" comment));
+in
 rec {
 
   /*
@@ -34,7 +39,7 @@ rec {
   inherit (import ./formats/java-properties/default.nix { inherit lib pkgs; })
     javaProperties;
 
-  json = {}: {
+  json = { ... }: {
 
     type = with lib.types; let
       valueType = nullOr (oneOf [
@@ -60,14 +65,20 @@ rec {
 
   };
 
-  yaml = {}: {
+  yaml = {
+    comment ? "Generated with Nix",
+    ...
+  }: {
 
-    generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
+    generate = let
+      addComment = lib.optionalString (comment != null) "echo ${lib.escapeShellArg (addCommentPrefix "#" comment)} > $out";
+    in name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
       nativeBuildInputs = [ remarshal ];
       value = builtins.toJSON value;
       passAsFile = [ "value" ];
     } ''
-      json2yaml "$valuePath" "$out"
+      ${addComment}
+      json2yaml "$valuePath" - >> $out
     '') {};
 
     type = with lib.types; let
@@ -87,6 +98,7 @@ rec {
   };
 
   ini = {
+    comment ? "Generated with Nix",
     # Represents lists as duplicate keys
     listsAsDuplicateKeys ? false,
     # Alternative to listsAsDuplicateKeys, converts list to non-list
@@ -131,11 +143,15 @@ rec {
               if lib.isList val then listToValue val else val
             )) value
           else value;
-      in pkgs.writeText name (lib.generators.toINI (removeAttrs args ["listToValue"]) transformedValue);
+        addComment = lib.optionalString (comment != null) "${(addCommentPrefix "#" comment)}\n";
+      in pkgs.writeText name (
+        addComment + (lib.generators.toINI (removeAttrs args ["listToValue"]) transformedValue)
+      );
 
   };
 
   keyValue = {
+    comment ? "Generated with Nix",
     # Represents lists as duplicate keys
     listsAsDuplicateKeys ? false,
     # Alternative to listsAsDuplicateKeys, converts list to non-list
@@ -180,11 +196,18 @@ rec {
               if lib.isList val then listToValue val else val
             ) value
           else value;
-      in pkgs.writeText name (lib.generators.toKeyValue (removeAttrs args ["listToValue"]) transformedValue);
+        addComment = lib.optionalString (comment != null) "${(addCommentPrefix "#" comment)}\n";
+      in pkgs.writeText name (
+        addComment + (lib.generators.toKeyValue (removeAttrs args ["listToValue"]) transformedValue)
+      );
 
   };
 
-  gitIni = { listsAsDuplicateKeys ? false, ... }@args: {
+  gitIni = {
+    comment ? "Generated with Nix",
+    listsAsDuplicateKeys ? false,
+    ...
+  }@args: {
 
     type = with lib.types; let
 
@@ -192,10 +215,15 @@ rec {
 
     in attrsOf (attrsOf (either iniAtom (attrsOf iniAtom)));
 
-    generate = name: value: pkgs.writeText name (lib.generators.toGitINI value);
+    generate = let
+      addComment = lib.optionalString (comment != null) "${(addCommentPrefix "#" comment)}\n";
+    in name: value: pkgs.writeText name (addComment + (lib.generators.toGitINI value));
   };
 
-  toml = {}: json {} // {
+  toml = {
+    comment ? "Generated with Nix",
+    ...
+  }: json {} // {
     type = with lib.types; let
       valueType = oneOf [
         bool
@@ -210,12 +238,15 @@ rec {
       };
     in valueType;
 
-    generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
+    generate = let
+      addComment = lib.optionalString (comment != null) "echo ${lib.escapeShellArg (addCommentPrefix "#" comment)} > $out";
+    in name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
       nativeBuildInputs = [ remarshal ];
       value = builtins.toJSON value;
       passAsFile = [ "value" ];
     } ''
-      json2toml "$valuePath" "$out"
+      ${addComment}
+      json2toml "$valuePath" - >> $out
     '') {};
 
   };
@@ -252,7 +283,11 @@ rec {
     [List]: <https://hexdocs.pm/elixir/List.html>
     [Tuple]: <https://hexdocs.pm/elixir/Tuple.html>
   */
-  elixirConf = { elixir ? pkgs.elixir }:
+  elixirConf = {
+    comment ? "Generated with Nix",
+    elixir ? pkgs.elixir,
+    ...
+  }:
     with lib; let
       toElixir = value: with builtins;
         if value == null then "nil" else
@@ -302,7 +337,9 @@ rec {
             "config ${rootKey}, ${key}, ${toElixir value}";
           keyConfigs = rootKey: values: mapAttrsToList (keyConfig rootKey) values;
           rootConfigs = flatten (mapAttrsToList keyConfigs values);
+          addComment = lib.optionalString (comment != null) "${(addCommentPrefix "#" comment)}\n";
         in
+        addComment +
         ''
           import Config
 
diff --git a/pkgs/pkgs-lib/formats/java-properties/default.nix b/pkgs/pkgs-lib/formats/java-properties/default.nix
index d3a4761f0f80..f0713d516e03 100644
--- a/pkgs/pkgs-lib/formats/java-properties/default.nix
+++ b/pkgs/pkgs-lib/formats/java-properties/default.nix
@@ -4,7 +4,7 @@ let
   inherit (types) attrsOf oneOf coercedTo str bool int float package;
 in
 {
-  javaProperties = { comment ? "Generated with Nix", boolToString ? lib.boolToString }: {
+  javaProperties = { comment ? "Generated with Nix", boolToString ? lib.boolToString, ... }: {
 
     # Design note:
     # A nested representation of inevitably leads to bad UX:
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 80df247f7b6a..ce004ea067d3 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -36,7 +36,7 @@ let
 in runBuildTests {
 
   testJsonAtoms = {
-    drv = evalFormat formats.json {} {
+    drv = evalFormat formats.json { comment = throw "The JSON generator should not evaluate a comment attribute."; } {
       null = null;
       false = false;
       true = true;
@@ -79,6 +79,8 @@ in runBuildTests {
       path = ./formats.nix;
     };
     expected = ''
+      # Generated with Nix
+
       attrs:
         foo: null
       'false': false
@@ -103,6 +105,8 @@ in runBuildTests {
       };
     };
     expected = ''
+      # Generated with Nix
+
       [foo]
       bool=true
       float=3.141000
@@ -120,6 +124,8 @@ in runBuildTests {
       };
     };
     expected = ''
+      # Generated with Nix
+
       [foo]
       bar=null
       bar=true
@@ -140,6 +146,8 @@ in runBuildTests {
       };
     };
     expected = ''
+      # Generated with Nix
+
       [foo]
       bar=null, true, test, 1.200000, 10
       baz=false
@@ -155,6 +163,8 @@ in runBuildTests {
       str = "string";
     };
     expected = ''
+      # Generated with Nix
+
       bool=true
       float=3.141000
       int=10
@@ -169,6 +179,8 @@ in runBuildTests {
       qux = "qux";
     };
     expected = ''
+      # Generated with Nix
+
       bar=null
       bar=true
       bar=test
@@ -186,6 +198,8 @@ in runBuildTests {
       qux = "qux";
     };
     expected = ''
+      # Generated with Nix
+
       bar=null, true, test, 1.200000, 10
       baz=false
       qux=qux
@@ -204,6 +218,8 @@ in runBuildTests {
       level1.level2.level3.level4 = "deep";
     };
     expected = ''
+      # Generated with Nix
+
       false = false
       float = 3.141
       int = 10
@@ -251,4 +267,16 @@ in runBuildTests {
       \u0627\u0644\u062c\u0628\u0631 = \u0623\u0643\u062b\u0631 \u0645\u0646 \u0645\u062c\u0631\u062f \u0623\u0631\u0642\u0627\u0645
     '';
   };
+
+  testMultiLineYamlComment = {
+    drv = evalFormat formats.yaml { comment = "One line\nAnother line"; } {
+      foo = "bar";
+    };
+    expected = ''
+      # One line
+      # Another line
+
+      foo: bar
+    '';
+  };
 }
