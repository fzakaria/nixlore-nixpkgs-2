From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc865Binary: disable stripping once again on ARMv8
Date: Sat, 19 Sep 2020 08:41:17 +0000
Message-ID: <98265.patch.ab85f1bf578e@nixpkgs.nixlore.dev>
In-Reply-To: <98265@nixpkgs.nixlore.dev>
References: <98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98265/commits/ab85f1bf578ed59548aeb2cfc61958a3b43f8398
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a latent bug with strip + patchelf on the GHC stage2
binary which got triggered again by patchelf 0.12. Until this is
properly fixed in patchelf, re-disable stripping.

Fixes #97407.
---
 pkgs/development/compilers/ghc/8.6.5-binary.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
index 41af279e83ff..e503146e48fc 100644
--- a/pkgs/development/compilers/ghc/8.6.5-binary.nix
+++ b/pkgs/development/compilers/ghc/8.6.5-binary.nix
@@ -117,6 +117,11 @@ stdenv.mkDerivation rec {
   # calls install-strip ...
   dontBuild = true;
 
+  # Stripping exposes a latent bug in patchelf (0.12, but possibly older
+  # versions too) and causes the resulting ghc binary to crash on ARMv8 when
+  # getting loaded by the dynamic linker. See #97407.
+  dontStrip = stdenv.hostPlatform.isAarch64;
+
   # On Linux, use patchelf to modify the executables so that they can
   # find editline/gmp.
   postFixup = stdenv.lib.optionalString stdenv.isLinux ''
