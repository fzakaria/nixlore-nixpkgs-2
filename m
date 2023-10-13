From: "Daniel Firth" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Partially revert "haskellPackages.mkDerivation: propagate pc deps for GHC >= 9.4"
Date: Fri, 13 Oct 2023 15:36:01 +0000
Message-ID: <260907.patch.f847bde72fe7@nixpkgs.nixlore.dev>
In-Reply-To: <260907@nixpkgs.nixlore.dev>
References: <260907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260907/commits/f847bde72fe72b1f22e6ca6bd8a83495df875bfd
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a83158c7b9c248032de5be0e69a38c5c44f00801.
---
 .../haskell-modules/generic-builder.nix       | 43 +------------------
 .../haskell-modules/hackage-packages.nix      |  1 -
 2 files changed, 2 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 7001e4220bae..b2e318e6f1b3 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -272,47 +272,8 @@ let
 
   isHaskellPkg = x: x ? isHaskellLibrary;
 
-  # Work around a Cabal bug requiring pkg-config --static --libs to work even
-  # when linking dynamically, affecting Cabal 3.8 and 3.9.
-  # https://github.com/haskell/cabal/issues/8455
-  #
-  # For this, we treat the runtime system/pkg-config dependencies of a Haskell
-  # derivation as if they were propagated from their dependencies which allows
-  # pkg-config --static to work in most cases.
-  allPkgconfigDepends =
-    let
-      # If __onlyPropagateKnownPkgConfigModules is set, packages without
-      # meta.pkgConfigModules will be filtered out, otherwise all packages in
-      # buildInputs and propagatePlainBuildInputs are propagated.
-      propagateValue = drv:
-        lib.isDerivation drv
-        && (__onlyPropagateKnownPkgConfigModules -> drv ? meta.pkgConfigModules);
-
-      # Take list of derivations and return list of the transitive dependency
-      # closure, only taking into account buildInputs. Loosely based on
-      # closePropagationFast.
-      propagatePlainBuildInputs = drvs:
-        builtins.map (i: i.val) (
-          builtins.genericClosure {
-            startSet = builtins.map (drv:
-              { key = drv.outPath; val = drv; }
-            ) (builtins.filter propagateValue drvs);
-            operator = { val, ... }:
-              builtins.concatMap (drv:
-                if propagateValue drv
-                then [ { key = drv.outPath; val = drv; } ]
-                else [ ]
-              ) (val.buildInputs or [ ] ++ val.propagatedBuildInputs or [ ]);
-          }
-        );
-    in
-
-    if __propagatePkgConfigDepends
-    then propagatePlainBuildInputs allPkgconfigDepends'
-    else allPkgconfigDepends';
-  allPkgconfigDepends' =
-    pkg-configDepends ++ libraryPkgconfigDepends ++ executablePkgconfigDepends ++
-    optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
+  allPkgconfigDepends = pkg-configDepends ++ libraryPkgconfigDepends ++ executablePkgconfigDepends ++
+                        optionals doCheck testPkgconfigDepends ++ optionals doBenchmark benchmarkPkgconfigDepends;
 
   depsBuildBuild = [ nativeGhc ]
     # CC_FOR_BUILD may be necessary if we have no C preprocessor for the host
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index f7749e4094a9..f8e3ec884461 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -261982,7 +261982,6 @@ self: {
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "sdl2-gfx-example";
-       broken = true;
      }) {inherit (pkgs) SDL2; inherit (pkgs) SDL2_gfx;};
 
   "sdl2-image" = callPackage
