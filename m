From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Simplify code a bit and use prefix/suffix naming
Date: Fri, 06 Jan 2023 20:50:10 +0000
Message-ID: <209375.patch.d469d6856466@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375/commits/d469d685646667870921b8a2419f4eaf715bd91b
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 30 +++++++++++++-----------------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 1b8c51001d24..ce5453375ba7 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -193,20 +193,16 @@ in /* No rec! Add dependencies on this file at the top. */ {
         # Fast happy path in case all roots are the same
         if all (path: path.root == firstPath.root) deconstructedPaths then firstPath.root
         # Slower sad path when that's not the case and we need to throw an error
-        else let
-          trigger = foldl'
-            (skip: path:
-              if path.root == firstPath.root then skip
-              else throw ''
-                lib.path.difference: Filesystem roots must be the same for all paths, but paths with different roots were given:
-                  ${firstPath.name} = ${toString firstPath.value} (root ${toString firstPath.root})
-                  ${toString path.name} = ${toString path.value} (root ${toString path.root})''
-            )
-            null
-            deconstructedPaths;
-          fallbackAbort =
-            abort "lib.path.difference: This should never happen and indicates a bug! Some paths don't have the same filesystem root but it couldn't be found!";
-        in seq trigger fallbackAbort;
+        else foldl'
+          (skip: path:
+            if path.root == firstPath.root then skip
+            else throw ''
+              lib.path.difference: Filesystem roots must be the same for all paths, but paths with different roots were given:
+                ${firstPath.name} = ${toString firstPath.value} (root ${toString firstPath.root})
+                ${toString path.name} = ${toString path.value} (root ${toString path.root})''
+          )
+          null
+          deconstructedPaths;
 
       commonAncestorLength =
         let
@@ -225,10 +221,10 @@ in /* No rec! Add dependencies on this file at the top. */ {
           # If we didn't do this one could evaluate `relativePaths` without an error even when there's no common root
           seq commonRoot (recurse 0);
 
-      commonAncestor = commonRoot
+      commonPrefix = commonRoot
         + ("/" + joinRelPath (take commonAncestorLength firstPath.components));
 
-      subpaths = listToAttrs (map (path:
+      suffix = listToAttrs (map (path:
         nameValuePair path.name (joinRelPath (drop commonAncestorLength path.components))
       ) deconstructedPaths);
     in
@@ -236,7 +232,7 @@ in /* No rec! Add dependencies on this file at the top. */ {
       (isAttrs paths)
       "lib.path.difference: The given argument is of type ${typeOf paths}, but an attribute set was expected";
     {
-      inherit commonAncestor subpaths;
+      inherit commonPrefix suffix;
     };
 
   /* Whether a value is a valid subpath string.
