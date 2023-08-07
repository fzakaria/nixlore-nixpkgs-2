From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.mkDerivation: allow overriding automatic propagation
Date: Mon, 07 Aug 2023 15:32:23 +0000
Message-ID: <247760.patch.32b0e07b183d@nixpkgs.nixlore.dev>
In-Reply-To: <247760@nixpkgs.nixlore.dev>
References: <247760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247760/commits/32b0e07b183d4ae539272d0a00ed2d6171bc0c06
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we can't reliably (or easily at least) tell what Cabal version is
used, we should allow overriding whether to propagate or not, although
GHC >= 9.3 is correct in most cases.
---
 .../haskell-modules/generic-builder.nix       | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 960dbf64d408..7001e4220bae 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -98,14 +98,21 @@ in
   # build products from that prior build as a starting point for accelerating
   # this build
 , previousIntermediates ? null
-, # For GHC >= 9.4 we currently automatically propagate the dependencies of
-  # allPkgconfigDepends to be direct dependencies to allow Cabal >= 3.8
-  # to call `pkg-config --libs --static` (https://github.com/haskell/cabal/issues/8455).
-  # This can easily lead to the argv limit being exceeded in linker or C compiler
-  # invocations. To work around this we can only propagate derivations that are
-  # known to provide pkg-config modules, as indicated by the presence of
-  # `meta.pkgConfigModules`. This option defaults to false for now, since this
-  # metadata is far from complete in nixpkgs.
+, # Cabal 3.8 which is shipped by default for GHC >= 9.3 always calls
+  # `pkg-config --libs --static` as part of the configure step. This requires
+  # Requires.private dependencies of pkg-config dependencies to be present in
+  # PKG_CONFIG_PATH which is normally not the case in nixpkgs (except in pkgsStatic).
+  # Since there is no patch or upstream patch yet, we replicate the automatic
+  # propagation of dependencies in pkgsStatic for allPkgConfigDepends for
+  # GHC >= 9.3 by default. This option allows overriding this behavior manually
+  # if mismatching Cabal and GHC versions are used.
+  # See also <https://github.com/haskell/cabal/issues/8455>.
+  __propagatePkgConfigDepends ? lib.versionAtLeast ghc.version "9.3"
+, # Propagation can easily lead to the argv limit being exceeded in linker or C
+  # compiler invocations. To work around this we can only propagate derivations
+  # that are known to provide pkg-config modules, as indicated by the presence
+  # of `meta.pkgConfigModules`. This option defaults to false for now, since
+  # this metadata is far from complete in nixpkgs.
   __onlyPropagateKnownPkgConfigModules ? false
 } @ args:
 
@@ -300,7 +307,7 @@ let
         );
     in
 
-    if lib.versionAtLeast ghc.version "9.3"
+    if __propagatePkgConfigDepends
     then propagatePlainBuildInputs allPkgconfigDepends'
     else allPkgconfigDepends';
   allPkgconfigDepends' =
