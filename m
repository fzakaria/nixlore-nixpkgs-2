From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] go -> recurse
Date: Fri, 06 Jan 2023 20:50:08 +0000
Message-ID: <209375.patch.2debd69ab072@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375/commits/2debd69ab0722553517d345222668a5001a1543e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index ca6848dfd1bf..a0ae6a1a6bf3 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -118,11 +118,11 @@ let
   # (generally `/`) and a subpath
   deconstructPath =
     let
-      go = components: path:
+      recurse = components: path:
         # If the parent of a path is the path itself, then it's a filesystem root
         if path == dirOf path then { root = path; inherit components; }
-        else go ([ (baseNameOf path) ] ++ components) (dirOf path);
-    in go [];
+        else recurse ([ (baseNameOf path) ] ++ components) (dirOf path);
+    in recurse [];
 
 in /* No rec! Add dependencies on this file at the top. */ {
 
@@ -206,7 +206,7 @@ in /* No rec! Add dependencies on this file at the top. */ {
 
       commonAncestorLength =
         let
-          go = index:
+          recurse = index:
             let firstComponent = elemAt firstPath.components index; in
             if all (path:
                 # If all paths have another level of components
@@ -214,12 +214,12 @@ in /* No rec! Add dependencies on this file at the top. */ {
                 # And they all match
                 && elemAt path.components index == firstComponent
               ) deconstructedPaths
-            then go (index + 1)
+            then recurse (index + 1)
             else index;
         in
           # Ensure that we have a common root before trying to find a common ancestor
           # If we didn't do this one could evaluate `relativePaths` without an error even when there's no common root
-          seq commonRoot (go 0);
+          seq commonRoot (recurse 0);
 
       commonAncestor = commonRoot
         + ("/" + joinRelPath (take commonAncestorLength firstPath.components));
