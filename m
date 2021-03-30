From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] julia_16: address nixpkgs-hammering warnings
Date: Tue, 30 Mar 2021 02:03:59 +0000
Message-ID: <118000.patch.92949f70bbe2@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000/commits/92949f70bbe2b1e1435b4edc20cf3bf164785488
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.6.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
index 789119782047..a3663cec1d78 100644
--- a/pkgs/development/compilers/julia/1.6.nix
+++ b/pkgs/development/compilers/julia/1.6.nix
@@ -2,7 +2,7 @@
 # build tools
 , gfortran, m4, makeWrapper, patchelf, perl, which, python3, cmake
 # libjulia dependencies
-, libunwind, readline, utf8proc, zlib, gmp
+, libunwind, utf8proc, gmp
 # standard library dependencies
 , curl, fftwSinglePrec, fftw, libgit2, libnghttp2, mpfr, openlibm, openspecfun, pcre2
 # linear algebra
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Even though we set "USE_SYSTEM_UTF8PROC=1", a patch is still necessary to
+    # use the nixpkgs version of utf8proc.
     ./use-system-utf8proc-julia-1.3.patch
 
     # Julia recompiles a precompiled file if the mtime stored *in* the
