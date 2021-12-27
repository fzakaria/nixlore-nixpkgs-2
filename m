From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable MEMPROF on aarch64-musl
Date: Mon, 27 Dec 2021 07:08:06 +0000
Message-ID: <152323.patch.510626742b54@nixpkgs.nixlore.dev>
In-Reply-To: <152323@nixpkgs.nixlore.dev>
References: <152323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152323/commits/510626742b54ca1ff5a754fb6f45f46cdf21bb29
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if either of SANITIZER, XRAY or MEMPROF is enabled, we may see

[  4%] Building CXX object lib/sanitizer_common/CMakeFiles/RTSanitizerCommonNoHooks.aarch64.dir/sanitizer_linux.cpp.o
/build/source/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp: In function 'bool __sanitizer::Aarch64GetESR(ucontext_t*, __sanitizer::u64*)':
/build/source/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp:1814:35: error: cannot convert 'long double*' to '__sanitizer::u8*' {aka 'unsigned char*'} in initialization
 1814 |   u8 *aux = ucontext->uc_mcontext.__reserved;
      |             ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
      |                                   |
      |                                   long double*

during the build as we are trying to build sanitizer_common files.
---
 pkgs/development/compilers/llvm/13/compiler-rt/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/13/compiler-rt/default.nix b/pkgs/development/compilers/llvm/13/compiler-rt/default.nix
index e30db5fcd954..482fe5939f58 100644
--- a/pkgs/development/compilers/llvm/13/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/13/compiler-rt/default.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation {
     "-DCOMPILER_RT_BUILD_SANITIZERS=OFF"
     "-DCOMPILER_RT_BUILD_XRAY=OFF"
     "-DCOMPILER_RT_BUILD_PROFILE=OFF"
+  ] ++ lib.optionals (isMusl && isAarch64) [
+    # disable MEMPROF + XRAY + SANITIZERS to prevent building sanitizer_common,
+    # which fails with
+    #    /build/source/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp: In function 'bool __sanitizer::Aarch64GetESR(ucontext_t*, __sanitizer::u64*)':
+    #    /build/source/compiler-rt/lib/sanitizer_common/sanitizer_linux.cpp:1814:35: error: cannot convert 'long double*' to '__sanitizer::u8*' {aka 'unsigned char*'} in initialization
+    "-DCOMPILER_RT_BUILD_MEMPROF=OFF"
   ] ++ lib.optionals ((useLLVM || bareMetal) && !haveLibc) [
     "-DCMAKE_C_COMPILER_WORKS=ON"
     "-DCMAKE_CXX_COMPILER_WORKS=ON"
