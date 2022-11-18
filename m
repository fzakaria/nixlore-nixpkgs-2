From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] use overrideAttrs in makeOverridable
Date: Fri, 18 Nov 2022 06:07:26 +0000
Message-ID: <201734.patch.587301b8ff82@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734/commits/587301b8ff820abb4f880a30486b70868e370253
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cb3a4b561151..1b57a594f89a 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -88,13 +88,32 @@ rec {
       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
       # Change the result of the function call by applying g to it
       overrideResult = g: makeOverridable (copyArgs (args: g (f args))) origArgs;
+
+      args =
+        (_: previousAttrs: {
+          passthru = (previousAttrs.passthru or { }) // {
+            override = overrideArgs;
+            overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
+            # error: stack overflow (possible infinite recursion)
+            #overrideAttrs = fdrv:
+            #  overrideResult (x: x.overrideAttrs fdrv);
+          };
+        });
+
     in
-      if builtins.isAttrs result then
+      if builtins.isAttrs result && result ? overrideAttrs then
+        (result.overrideAttrs args) #// {
+          # is this even necessary?
+          # nix-diff shows no difference in cross/non
+          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#nix.drvPath") $(nix eval --raw ".#nix.drvPath")
+          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#pkgsCross.aarch64-multiplatform.nix.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.nix.drvPath")
+          #overrideAttrs = fdrv:
+          #  overrideResult (x: x.overrideAttrs fdrv);
+        #}
+      else if builtins.isAttrs result then
         result // {
           override = overrideArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
-          ${if result ? overrideAttrs then "overrideAttrs" else null} = fdrv:
-            overrideResult (x: x.overrideAttrs fdrv);
         }
       else if lib.isFunction result then
         # Transform the result into a functor while propagating its arguments
