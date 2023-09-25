From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] replaceDirectDependencies: split off from replaceDependencies
Date: Mon, 25 Sep 2023 09:20:15 +0000
Message-ID: <257234.patch.ef100396b24c@nixpkgs.nixlore.dev>
In-Reply-To: <257234@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234/commits/ef100396b24c406db0f23833550bb6aedbaa2724
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows both swapping out and reusing the rewrite machinery.
---
 nixos/modules/system/activation/top-level.nix |  4 ++-
 pkgs/build-support/replace-dependencies.nix   | 31 ++++++-------------
 .../replace-direct-dependencies.nix           | 25 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 40 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/build-support/replace-direct-dependencies.nix

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 1fdf4c3883da..1b0a62c2e8e7 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -74,7 +74,9 @@ let
       baseSystemAssertWarn
     else
       (pkgs.replaceDependencies.override {
-        nix = config.nix.package;
+        replaceDirectDependencies = pkgs.replaceDirectDependencies.override {
+          nix = config.nix.package;
+        };
       }) {
         drv = baseSystemAssertWarn;
         inherit replacements cutoffPackages;
diff --git a/pkgs/build-support/replace-dependencies.nix b/pkgs/build-support/replace-dependencies.nix
index 2af6d19c268d..af0a2c05d623 100644
--- a/pkgs/build-support/replace-dependencies.nix
+++ b/pkgs/build-support/replace-dependencies.nix
@@ -1,7 +1,7 @@
 {
-  runCommandLocal,
-  nix,
   lib,
+  runCommandLocal,
+  replaceDirectDependencies,
 }:
 
 # Replace some dependencies in the requisites tree of drv, propagating the change all the way up the tree, even within other replacements, without a full rebuild.
@@ -43,15 +43,13 @@ let
   inherit (builtins) unsafeDiscardStringContext appendContext;
   inherit (lib)
     trace
-    substring
     stringLength
-    concatStringsSep
-    mapAttrsToList
     listToAttrs
     attrValues
     mapAttrs
     filter
     hasAttr
+    mapAttrsToList
     all
     ;
   inherit (lib.attrsets) mergeAttrsList;
@@ -90,21 +88,6 @@ let
           echo }) > $out
         ''
       ).outPath;
-  rewriteHashes =
-    drv: rewrites:
-    if rewrites == { } then
-      drv
-    else
-      let
-        drvName = substring 33 (stringLength (baseNameOf drv)) (baseNameOf drv);
-      in
-      runCommandLocal drvName { nixStore = "${nix}/bin/nix-store"; } ''
-        $nixStore --dump ${drv} | sed 's|${baseNameOf drv}|'$(basename $out)'|g' | sed -e ${
-          concatStringsSep " -e " (
-            mapAttrsToList (name: value: "'s|${baseNameOf name}|${baseNameOf value}|g'") rewrites
-          )
-        } | $nixStore --restore $out
-      '';
 
   knownDerivations = [ drv ] ++ map ({ newDependency, ... }: newDependency) replacements;
   referencesMemo = listToAttrs (
@@ -162,7 +145,13 @@ let
           }) rewrittenReferences
         );
       in
-      rewriteHashes storePathOrKnownDerivationMemo.${drv} rewrites
+      replaceDirectDependencies {
+        drv = storePathOrKnownDerivationMemo.${drv};
+        replacements = mapAttrsToList (name: value: {
+          oldDependency = name;
+          newDependency = value;
+        }) rewrites;
+      }
     ) relevantReferences
     // listToAttrs (
       map (drv: {
diff --git a/pkgs/build-support/replace-direct-dependencies.nix b/pkgs/build-support/replace-direct-dependencies.nix
new file mode 100644
index 000000000000..b579a097c442
--- /dev/null
+++ b/pkgs/build-support/replace-direct-dependencies.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  runCommandLocal,
+  nix,
+}:
+
+# Replace some direct dependencies of drv, not recursing into the dependency tree.
+# You likely want to use replaceDependencies instead, unless you plan to implement your own recursion mechanism.
+{ drv, replacements ? [ ] }:
+let inherit (lib) all stringLength substring concatStringsSep;
+in assert all ({ oldDependency, newDependency }:
+  stringLength oldDependency == stringLength newDependency) replacements;
+if replacements == [ ] then
+  drv
+else
+  let drvName = substring 33 (stringLength (baseNameOf drv)) (baseNameOf drv);
+  in runCommandLocal drvName { nixStore = "${nix}/bin/nix-store"; } ''
+    $nixStore --dump ${drv} | sed 's|${
+      baseNameOf drv
+    }|'$(basename $out)'|g' | sed -e ${
+      concatStringsSep " -e " (map ({ oldDependency, newDependency }:
+        "'s|${baseNameOf oldDependency}|${baseNameOf newDependency}|g'")
+        replacements)
+    } | $nixStore --restore $out
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 646c4273f4ed..714d4623d25a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1319,6 +1319,8 @@ with pkgs;
 
   replaceVars = callPackage ../build-support/replace-vars { };
 
+  replaceDirectDependencies = callPackage ../build-support/replace-direct-dependencies.nix { };
+
   nukeReferences = callPackage ../build-support/nuke-references {
     inherit (darwin) signingUtils;
   };
