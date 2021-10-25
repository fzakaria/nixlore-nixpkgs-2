From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] RFC: stdenv: enable parallel builds by default in make-derivation.nix
Date: Mon, 25 Oct 2021 22:47:20 +0000
Message-ID: <142904.patch.21a7320e5c73@nixpkgs.nixlore.dev>
In-Reply-To: <142904@nixpkgs.nixlore.dev>
References: <142904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142904/commits/21a7320e5c73a8226e7f90244dd62a52a8ddbf4c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vast majority of packages can be built in parallel without problems.
My initial goal was to speed up initial bootstrap slightly where
packages like `bison` or `coreutils` happened to build sequentially
kist because it's a default.

This change flips the default to parallel builds for make-based
derivations. We expect some build failure fallou which in worst case
should be easy to fix with:

    # <why it fails>
    enableParallelBuilding = false;

Issue: https://github.com/NixOS/nixpkgs/issues/142338
---
 pkgs/stdenv/generic/make-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 2465449867cb..49737299fc48 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -60,6 +60,8 @@ in
     (stdenv.hostPlatform != stdenv.buildPlatform)
     [ "build" "host" ]
 
+, enableParallelBuilding ? true
+
 # TODO(@Ericson2314): Make unconditional / resolve #33599
 # Check phase
 , doCheck ? config.doCheckByDefault or false
@@ -310,7 +312,8 @@ else let
           llvm-config = 'llvm-config-native'
         '';
       in [ "--cross-file=${crossFile}" ] ++ mesonFlags;
-    } // lib.optionalAttrs (attrs.enableParallelBuilding or false) {
+    } // lib.optionalAttrs enableParallelBuilding {
+      inherit enableParallelBuilding;
       enableParallelChecking = attrs.enableParallelChecking or true;
     } // lib.optionalAttrs (hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl) {
       NIX_HARDENING_ENABLE = enabledHardeningOptions;
