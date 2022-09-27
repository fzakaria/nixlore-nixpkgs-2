From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] add the ability to change the source filter for cabal2nix
Date: Tue, 27 Sep 2022 15:27:19 +0000
Message-ID: <193199.patch.d21f17dcd8c1@nixpkgs.nixlore.dev>
In-Reply-To: <193199@nixpkgs.nixlore.dev>
References: <193199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193199/commits/d21f17dcd8c1a925a931f9fd61a1b64e557ef56f
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/make-package-set.nix      | 46 ++++++++++++-------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 9d7cbe6f8f1b..162ab61b6c9e 100644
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
