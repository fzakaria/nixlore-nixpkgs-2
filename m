From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] split types.listOf into the "nixos version" and the "nix version"
Date: Thu, 19 May 2022 03:21:38 +0000
Message-ID: <173568.patch.f979d746ad32@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568/commits/f979d746ad320461e20558faccbdf621c9cd1051
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix                                  | 11 ++++++++---
 .../manual/development/option-types.section.md | 10 ++++++++--
 pkgs/pkgs-lib/formats.nix                      | 10 +++++-----
 pkgs/stdenv/generic/check-meta.nix             | 18 +++++++++---------
 pkgs/top-level/config.nix                      |  4 ++--
 5 files changed, 32 insertions(+), 21 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 6be39ef196e3..9e6cc1768adc 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -163,7 +163,7 @@ rec {
 
 
   # When adding new types don't forget to document them in
-  # nixos/doc/manual/development/option-types.xml!
+  # nixos/doc/manual/development/option-types.section.md!
   types = rec {
 
     raw = mkOptionType rec {
@@ -395,10 +395,12 @@ rec {
       merge = mergeEqualOption;
     };
 
-    listOf = elemType: mkOptionType rec {
+    # NixOS apparently has a different notion of "type" than nix(lang)
+    # does; see discussion in GH #173568
+    listOfGeneralized = isNixOS: elemType: mkOptionType rec {
       name = "listOf";
       description = "list of ${elemType.description}s";
-      check = v: isList v && all (e: elemType.check e || e ? _type ) v;
+      check = v: isList v && (isNixOS || all elemType.check v);
       merge = loc: defs:
         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
           imap1 (m: def':
@@ -417,6 +419,9 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
+    listOf  = listOfGeneralized true;
+    listOf' = listOfGeneralized false;
+
     nonEmptyListOf = elemType:
       let list = addCheck (types.listOf elemType) (l: l != []);
       in list // {
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 00f1d85bdb61..fc8f05b48e9c 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -227,8 +227,14 @@ Composed types are types that take a type as parameter. `listOf
 
 `types.listOf` *`t`*
 
-:   A list of *`t`* type, e.g. `types.listOf
-          int`. Multiple definitions are merged with list concatenation.
+: A list, probably but not certainly of *`t`* type, e.g. `types.listOf
+  int`. Multiple definitions are merged with list concatenation.  The
+  `check` method will not examine the types of the list elements.
+
+`types.listOf'` *`t`*
+
+: A list of *`t`* type, e.g. `types.listOf' int`. Multiple definitions
+  are merged with list concatenation.
 
 `types.attrsOf` *`t`*
 
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index cb46b63dd0c4..13bd31d6f974 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -44,7 +44,7 @@ rec {
         str
         path
         (attrsOf valueType)
-        (listOf valueType)
+        (listOf' valueType)
       ]) // {
         description = "JSON value";
       };
@@ -78,7 +78,7 @@ rec {
         str
         path
         (attrsOf valueType)
-        (listOf valueType)
+        (listOf' valueType)
       ]) // {
         description = "YAML value";
       };
@@ -110,7 +110,7 @@ rec {
 
       iniAtom =
         if listsAsDuplicateKeys then
-          coercedTo singleIniAtom lib.singleton (listOf singleIniAtom) // {
+          coercedTo singleIniAtom lib.singleton (listOf' singleIniAtom) // {
             description = singleIniAtom.description + " or a list of them for duplicate keys";
           }
         else if listToValue != null then
@@ -155,7 +155,7 @@ rec {
         str
         path
         (attrsOf valueType)
-        (listOf valueType)
+        (listOf' valueType)
       ] // {
         description = "TOML value";
       };
@@ -269,7 +269,7 @@ rec {
             float
             str
             (attrsOf valueType)
-            (listOf valueType)
+            (listOf' valueType)
           ]) // {
           description = "Elixir value";
         };
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 47ff6df935b0..217de4b85824 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -222,14 +222,14 @@ let
     mainProgram = str;
     longDescription = str;
     branch = str;
-    homepage = either (listOf str) str;
+    homepage = either (listOf' str) str;
     downloadPage = str;
-    changelog = either (listOf str) str;
-    license = let license = either lib.types.attrs str; in either license (listOf license);
-    maintainers = listOf (attrsOf str);
+    changelog = either (listOf' str) str;
+    license = let license = either lib.types.attrs str; in either license (listOf' license);
+    maintainers = listOf' (attrsOf str);
     priority = int;
-    platforms = listOf str;
-    hydraPlatforms = listOf str;
+    platforms = listOf' str;
+    hydraPlatforms = listOf' str;
     broken = bool;
     unfree = bool;
     unsupported = bool;
@@ -248,12 +248,12 @@ let
 
     # Weirder stuff that doesn't appear in the documentation?
     maxSilent = int;
-    knownVulnerabilities = listOf str;
+    knownVulnerabilities = listOf' str;
     name = str;
     version = str;
     tag = str;
-    executables = listOf str;
-    outputsToInstall = listOf str;
+    executables = listOf' str;
+    outputsToInstall = listOf' str;
     position = str;
     available = bool;
     isBuildPythonPackage = platforms;
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 8c15e63e5fb1..4a06dedb9ca4 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -21,7 +21,7 @@ let
     /* Internal stuff */
 
     warnings = mkOption {
-      type = types.listOf types.str;
+      type = types.listOf' types.str;
       default = [];
       internal = true;
     };
@@ -99,7 +99,7 @@ let
     };
 
     showDerivationWarnings = mkOption {
-      type = types.listOf (types.enum [ "maintainerless" ]);
+      type = types.listOf' (types.enum [ "maintainerless" ]);
       default = [];
       description = ''
         Which warnings to display for potentially dangerous
