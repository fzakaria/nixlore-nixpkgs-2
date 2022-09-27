From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Revert the changes to callCabal2nixWithOptions
Date: Tue, 27 Sep 2022 15:27:22 +0000
Message-ID: <193199.patch.a9e3640a7834@nixpkgs.nixlore.dev>
In-Reply-To: <193199@nixpkgs.nixlore.dev>
References: <193199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193199/commits/a9e3640a7834050cdbb555ce0ce1100e02f76718
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/make-package-set.nix      | 46 +++++++------------
 1 file changed, 17 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 162ab61b6c9e..9d7cbe6f8f1b 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -181,37 +181,9 @@ let
       };
     }) (self.callPackage src args);
 
-    # Creates a Haskell package from a source package by calling cabal2nix on the source.
-    callCabal2nixWithOptions' =
-      { name
-      , src
-      , extraCabal2nixOptions ? ""
-      , pathFilter ? path: type:
-          pkgs.lib.hasSuffix ".cabal" path || baseNameOf path == "package.yaml"
-      }: args:
-        let
-          expr = self.haskellSrc2nix {
-            inherit name extraCabal2nixOptions;
-            src = if pkgs.lib.canCleanSource src
-            then pkgs.lib.cleanSourceWith { inherit src; filter = pathFilter; }
-            else src;
-          };
-        in
-          overrideCabal (
-            orig: {
-              inherit src;
-            }
-          ) (callPackageKeepDeriver expr args);
-
-    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
-      callCabal2nixWithOptions' {
-        inherit name src extraCabal2nixOptions;
-      } args;
-
 in package-set { inherit pkgs lib callPackage; } self // {
 
-    inherit mkDerivation callPackage haskellSrc2nix hackage2nix buildHaskellPackages
-      callCabal2nixWithOptions callCabal2nixWithOptions';
+    inherit mkDerivation callPackage haskellSrc2nix hackage2nix buildHaskellPackages;
 
     inherit (haskellLib) packageSourceOverrides;
 
@@ -237,6 +209,22 @@ in package-set { inherit pkgs lib callPackage; } self // {
            inherit sha256;
          });
 
+    # Creates a Haskell package from a source package by calling cabal2nix on the source.
+    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
+      let
+        filter = path: type:
+                   pkgs.lib.hasSuffix ".cabal" path ||
+                   baseNameOf path == "package.yaml";
+        expr = self.haskellSrc2nix {
+          inherit name extraCabal2nixOptions;
+          src = if pkgs.lib.canCleanSource src
+                  then pkgs.lib.cleanSourceWith { inherit src filter; }
+                else src;
+        };
+      in overrideCabal (orig: {
+           inherit src;
+         }) (callPackageKeepDeriver expr args);
+
     callCabal2nix = name: src: args: self.callCabal2nixWithOptions name src "" args;
 
     # : { root : Path
