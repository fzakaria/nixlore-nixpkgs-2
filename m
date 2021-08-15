From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeOverridable: Preserve function arguments
Date: Sun, 15 Aug 2021 22:06:07 +0000
Message-ID: <134272.patch.78d113e0979d@nixpkgs.nixlore.dev>
In-Reply-To: <134272@nixpkgs.nixlore.dev>
References: <134272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134272/commits/78d113e0979d13b9b83e10fefdc4860ff6bc5086
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

nix-repl> lib.functionArgs (lib.makeOverridable ({ foo ? null, bar }: { }))
{ }

After:

nix-repl> lib.functionArgs (lib.makeOverridable ({ foo ? null, bar }: { }))
{ bar = false; foo = true; }

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 lib/customisation.nix | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c17cb0d0f8e5..fd3be9decaad 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -64,21 +64,20 @@ rec {
      "<pkg>.overrideDerivation" to learn about `overrideDerivation` and caveats
      related to its use.
   */
-  makeOverridable = f: origArgs:
-    let
-      result = f origArgs;
-
-      # Creates a functor with the same arguments as f
-      copyArgs = g: lib.setFunctionArgs g (lib.functionArgs f);
-      # Changes the original arguments with (potentially a function that returns) a set of new attributes
-      overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
-
-      # Re-call the function but with different arguments
-      overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
-      # Change the result of the function call by applying g to it
-      overrideResult = g: makeOverridable (copyArgs (args: g (f args))) origArgs;
-    in
-      if builtins.isAttrs result then
+  makeOverridable = f:
+    let fArgs = lib.functionArgs f;
+    in lib.setFunctionArgs (origArgs:
+      let
+        result = f origArgs;
+
+        # Changes the original arguments with (potentially a function that returns) a set of new attributes
+        overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
+
+        # Re-call the function but with different arguments
+        overrideArgs = lib.setFunctionArgs (newArgs: makeOverridable f (overrideWith newArgs)) fArgs;
+        # Change the result of the function call by applying g to it
+        overrideResult = g: makeOverridable (lib.setFunctionArgs (args: g (f args)) fArgs) origArgs;
+      in if builtins.isAttrs result then
         result // {
           override = overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
@@ -90,7 +89,7 @@ rec {
         lib.setFunctionArgs result (lib.functionArgs result) // {
           override = overrideArgs;
         }
-      else result;
+      else result) fArgs;
 
 
   /* Call the package function in the file `fn' with the required
