From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "use overrideAttrs in makeOverridable"
Date: Fri, 18 Nov 2022 06:07:27 +0000
Message-ID: <201734.patch.65e307825c22@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734/commits/65e307825c223112eaf9492c3d91aa2d94bffa80
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a2cee1acda1f6a07ba2092147075f8812292acf5.
---
 lib/customisation.nix | 25 +++----------------------
 1 file changed, 3 insertions(+), 22 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 1b57a594f89a..cb3a4b561151 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -88,32 +88,13 @@ rec {
       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
       # Change the result of the function call by applying g to it
       overrideResult = g: makeOverridable (copyArgs (args: g (f args))) origArgs;
-
-      args =
-        (_: previousAttrs: {
-          passthru = (previousAttrs.passthru or { }) // {
-            override = overrideArgs;
-            overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
-            # error: stack overflow (possible infinite recursion)
-            #overrideAttrs = fdrv:
-            #  overrideResult (x: x.overrideAttrs fdrv);
-          };
-        });
-
     in
-      if builtins.isAttrs result && result ? overrideAttrs then
-        (result.overrideAttrs args) #// {
-          # is this even necessary?
-          # nix-diff shows no difference in cross/non
-          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#nix.drvPath") $(nix eval --raw ".#nix.drvPath")
-          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#pkgsCross.aarch64-multiplatform.nix.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.nix.drvPath")
-          #overrideAttrs = fdrv:
-          #  overrideResult (x: x.overrideAttrs fdrv);
-        #}
-      else if builtins.isAttrs result then
+      if builtins.isAttrs result then
         result // {
           override = overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
+          ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
+            overrideResult (x: x.overrideAttrs fdrv);
         }
       else if lib.isFunction result then
         # Transform the result into a functor while propagating its arguments
