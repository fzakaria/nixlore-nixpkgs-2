From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskellPackages.mkDerivation: opt to only propagate pkgConfigModules
Date: Mon, 07 Aug 2023 15:32:22 +0000
Message-ID: <247760.patch.0a45f6f54466@nixpkgs.nixlore.dev>
In-Reply-To: <247760@nixpkgs.nixlore.dev>
References: <247760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247760/commits/0a45f6f54466cff8cb4e85c01fb42414c0214527
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main idea is to limit the amount of flags passed to Setup.hs as well
as, consequently, linkers and C compilers. E.g. in the case of
gi-javascriptcore, the default behavior causes the argv limit to be
exceeded.
---
 .../haskell-modules/generic-builder.nix       | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index e47a0ecfa63f..960dbf64d408 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -98,6 +98,15 @@ in
   # build products from that prior build as a starting point for accelerating
   # this build
 , previousIntermediates ? null
+, # For GHC >= 9.4 we currently automatically propagate the dependencies of
+  # allPkgconfigDepends to be direct dependencies to allow Cabal >= 3.8
+  # to call `pkg-config --libs --static` (https://github.com/haskell/cabal/issues/8455).
+  # This can easily lead to the argv limit being exceeded in linker or C compiler
+  # invocations. To work around this we can only propagate derivations that are
+  # known to provide pkg-config modules, as indicated by the presence of
+  # `meta.pkgConfigModules`. This option defaults to false for now, since this
+  # metadata is far from complete in nixpkgs.
+  __onlyPropagateKnownPkgConfigModules ? false
 } @ args:
 
 assert editedCabalFile != null -> revision != null;
@@ -265,6 +274,13 @@ let
   # pkg-config --static to work in most cases.
   allPkgconfigDepends =
     let
+      # If __onlyPropagateKnownPkgConfigModules is set, packages without
+      # meta.pkgConfigModules will be filtered out, otherwise all packages in
+      # buildInputs and propagatePlainBuildInputs are propagated.
+      propagateValue = drv:
+        lib.isDerivation drv
+        && (__onlyPropagateKnownPkgConfigModules -> drv ? meta.pkgConfigModules);
+
       # Take list of derivations and return list of the transitive dependency
       # closure, only taking into account buildInputs. Loosely based on
       # closePropagationFast.
@@ -273,12 +289,12 @@ let
           builtins.genericClosure {
             startSet = builtins.map (drv:
               { key = drv.outPath; val = drv; }
-            ) (builtins.filter lib.isDerivation drvs);
+            ) (builtins.filter propagateValue drvs);
             operator = { val, ... }:
               builtins.concatMap (drv:
-                if !lib.isDerivation drv
-                then [ ]
-                else [ { key = drv.outPath; val = drv; } ]
+                if propagateValue drv
+                then [ { key = drv.outPath; val = drv; } ]
+                else [ ]
               ) (val.buildInputs or [ ] ++ val.propagatedBuildInputs or [ ]);
           }
         );
