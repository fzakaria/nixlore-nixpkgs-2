From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] Improve some error messages and add some code comments
Date: Sat, 25 Mar 2023 01:13:50 +0000
Message-ID: <222981.patch.49baed02d01a@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/49baed02d01a5dc860356ad40cdc78e124cac057
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index c156ab8cae91..83a8489f3e16 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -141,6 +141,14 @@ let
         _create value type
       else
         # Always coerce to a directory
+        # If we don't do this we run into problems like:
+        # - What should `importToStore { base = ./default.nix; entryPoint = ./default.nix; fileset = difference ./default.nix ./default.nix; }` do?
+        #   - Importing an empty directory wouldn't make much sense because our `base` is a file
+        #   - Neither can we create a store path containing nothing at all
+        #   - The only option is to throw an error that `base` should be a directory
+        # - Should `filter (file: file.name == "default.nix") ./default.nix` run the predicate on the ./default.nix file?
+        #   - If no, should the result include or exclude ./default.nix? In any case, it would be confusing and inconsistent
+        #   - If yes, it needs to consider ./. to have influence the filesystem result, so filter would change the necessary base
         _create (dirOf value)
           (_nestTree
             (dirOf value)
@@ -483,13 +491,21 @@ in {
               localTree == "directory";
         in recurse baseComponentsLength sparseTree;
     in
-    if ! hasPrefix base entryPoint then
-      throw "lib.fileset.importToStore: The entryPoint \"${toString entryPoint}\" is not under the base \"${toString base}\"."
-    # Ensure that the entryPoint exists in the result
+    if pathType entryPoint != "directory" then
+      # This would also be caught by the `may be influenced` condition further down, because of how files always set their containing directories as the base
+      # We can catch this earlier here for a better error message
+      throw "lib.fileset.importToStore: The entryPoint \"${toString entryPoint}\" is expected to be a path pointing to a directory, but it's pointing to a file instead."
+    else if ! hasPrefix base entryPoint then
+      throw "lib.fileset.importToStore: The entryPoint \"${toString entryPoint}\" is expected to be under the base \"${toString base}\", but it's not."
+    else if ! hasPrefix base actualFileset._base then
+      throw "lib.fileset.importToStore: The fileset may be influenced by some files in \"${toString actualFileset._base}\", which is outside of the base directory \"${toString base}\"."
     else if ! inSet (deconstruct entryPoint).components then
+      # This likely indicates a mistake, catching this here also ensures we don't have to handle this special case of a potential empty directory
       throw "lib.fileset.importToStore: The fileset contains no files under the entryPoint \"${toString entryPoint}\"."
     else
     let
+      # We're not using `lib.sources`, because sources with `_subpath` and `_root` can't be composed properly with those functions
+      # The default behavior of those functions reimporting the store path is more correct
       root = builtins.path {
         inherit name;
         path = base;
