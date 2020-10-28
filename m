From: "Christoph Stich" <christoph.n.stich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Updates from review
Date: Wed, 28 Oct 2020 13:45:50 +0000
Message-ID: <101933.patch.3f7c8508930d@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933/commits/3f7c8508930d32f45325c00ab87871fe4b9b570d
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.5.nix | 10 ++++------
 pkgs/top-level/all-packages.nix          |  1 -
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
index c69fe9d32ee7..5d139351877e 100644
--- a/pkgs/development/compilers/julia/1.5.nix
+++ b/pkgs/development/compilers/julia/1.5.nix
@@ -5,7 +5,7 @@
 # libjulia dependencies
 , libunwind, readline, utf8proc, zlib
 # standard library dependencies
-, curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
+, curl, fftwSinglePrec, fftw, libgit2, mpfr, openlibm, openspecfun, pcre2
 # linear algebra
 , blas, lapack, arpack
 # Darwin frameworks
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
+    arpack fftw fftwSinglePrec libgit2 libunwind mpfr
     pcre2.dev blas lapack openlibm openspecfun readline utf8proc
     zlib
   ] ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices];
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
 
       "USE_SYSTEM_ARPACK=1"
       "USE_SYSTEM_FFTW=1"
-      "USE_SYSTEM_GMP=1"
+      "USE_SYSTEM_GMP=0"
       "USE_SYSTEM_LIBGIT2=1"
       "USE_SYSTEM_LIBUNWIND=1"
 
@@ -113,14 +113,12 @@ stdenv.mkDerivation rec {
     ];
 
   LD_LIBRARY_PATH = makeLibraryPath [
-    arpack fftw fftwSinglePrec gmp libgit2 mpfr blas openlibm
+    arpack fftw fftwSinglePrec libgit2 mpfr blas openlibm
     openspecfun pcre2 lapack
   ];
 
   enableParallelBuilding = true;
 
-  # doCheck = !stdenv.isDarwin;
-  # checkTarget = "testall";
   # Julia's tests require read/write access to $HOME
   preCheck = ''
     export HOME="$NIX_BUILD_TOP"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bd262db2b10..98a1590cb2dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9361,7 +9361,6 @@ in
   };
 
 julia_15 = callPackage ../development/compilers/julia/1.5.nix {
-    gmp = gmp6;
     inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
   };
 
