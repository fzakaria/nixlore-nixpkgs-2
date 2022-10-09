From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.callCabal2nixWithOptions: allow setting source filter
Date: Sun, 09 Oct 2022 21:32:04 +0000
Message-ID: <195285.patch.cc25dabfe5f1@nixpkgs.nixlore.dev>
In-Reply-To: <195285@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285/commits/cc25dabfe5f170fa85a4b2cbde354f1d930a8570
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful if you use hpack's ability to include files: previously
callCabal2nix did not allow you to include those extra yaml files.

This change is backward compatible: it introduces a
callCabal2nixWithOptions' that has the new features as an attribute set,
then changes callCabal2nixWithOptions to work as previously, but as a
wrapper of callCabal2nixWithOptions'.
---
 .../haskell-modules/make-package-set.nix      | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 843d1a9694c3..d43e01d24911 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -181,9 +181,37 @@ let
       };
     }) (self.callPackage src args);
 
+    # Creates a Haskell package from a source package by calling cabal2nix on the source.
+    callCabal2nixWithOptions' =
+      { name
+      , src
+      , extraCabal2nixOptions ? ""
+      , pathFilter ? path: type:
+          pkgs.lib.hasSuffix ".cabal" path || baseNameOf path == "package.yaml"
+      }: args:
+        let
+          expr = self.haskellSrc2nix {
+            inherit name extraCabal2nixOptions;
+            src = if pkgs.lib.canCleanSource src
+            then pkgs.lib.cleanSourceWith { inherit src; filter = pathFilter; }
+            else src;
+          };
+        in
+          overrideCabal (
+            orig: {
+              inherit src;
+            }
+          ) (callPackageKeepDeriver expr args);
+
+    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
+      callCabal2nixWithOptions' {
+        inherit name src extraCabal2nixOptions;
+      } args;
+
 in package-set { inherit pkgs lib callPackage; } self // {
 
-    inherit mkDerivation callPackage haskellSrc2nix hackage2nix buildHaskellPackages;
+    inherit mkDerivation callPackage haskellSrc2nix hackage2nix buildHaskellPackages
+      callCabal2nixWithOptions callCabal2nixWithOptions';
 
     inherit (haskellLib) packageSourceOverrides;
 
@@ -209,22 +237,6 @@ in package-set { inherit pkgs lib callPackage; } self // {
            inherit sha256;
          });
 
-    # Creates a Haskell package from a source package by calling cabal2nix on the source.
-    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
-      let
-        filter = path: type:
-                   pkgs.lib.hasSuffix ".cabal" path ||
-                   baseNameOf path == "package.yaml";
-        expr = self.haskellSrc2nix {
-          inherit name extraCabal2nixOptions;
-          src = if pkgs.lib.canCleanSource src
-                  then pkgs.lib.cleanSourceWith { inherit src filter; }
-                else src;
-        };
-      in overrideCabal (orig: {
-           inherit src;
-         }) (callPackageKeepDeriver expr args);
-
     callCabal2nix = name: src: args: self.callCabal2nixWithOptions name src "" args;
 
     # : { root : Path
