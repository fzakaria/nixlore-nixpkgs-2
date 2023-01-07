From: "Matthew \"strager\" Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] llvmPackages_15.libcxx/libcxxabi: fix build on Linux AArch64
Date: Sat, 07 Jan 2023 18:42:56 +0000
Message-ID: <209536.patch.8c01b12d1821@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536/commits/8c01b12d1821f728adbc53e61a4ca7c41903db0f
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/15/default.nix     | 14 ++++++++++++--
 .../compilers/llvm/15/libcxx/default.nix           |  5 +++++
 .../compilers/llvm/15/libcxxabi/default.nix        |  5 +++++
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
index 46e3397facee..73eb859c3971 100644
--- a/pkgs/development/compilers/llvm/15/default.nix
+++ b/pkgs/development/compilers/llvm/15/default.nix
@@ -251,13 +251,23 @@ let
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoLibcxx
-               else stdenv;
+               else (
+                 # libcxxabi >= 15 does not build on gcc10 due to missing __builtin_bit_cast.
+                 if stdenv.cc.isGNU && lib.versionOlder stdenv.cc.version "11"
+                 then pkgs.gcc11Stdenv
+                 else stdenv
+               );
     };
 
     libcxxabi = let
       stdenv_ = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoLibcxx
-               else stdenv;
+               else (
+                 # libcxxabi >= 15 does not build on gcc10 due to missing __builtin_bit_cast.
+                 if stdenv.cc.isGNU && lib.versionOlder stdenv.cc.version "11"
+                 then pkgs.gcc11Stdenv
+                 else stdenv
+               );
       cxx-headers = callPackage ./libcxx {
         inherit llvm_meta;
         stdenv = stdenv_;
diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
index 170c388941f6..99203f3494db 100644
--- a/pkgs/development/compilers/llvm/15/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/15/libcxx/default.nix
@@ -76,6 +76,11 @@ stdenv.mkDerivation rec {
       "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
     ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
 
+  # On AArch64, GCC normally finds __aarch64_swp8_acq_rel and other symbols
+  # inside libgcc.a. But libcxx does not want to depend on libgcc.a
+  # (-nodefaultlibs). Embed atomics in libcxx.
+  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.cc.isGNU && stdenv.isAarch64) [ "-mno-outline-atomics" ];
+
   buildFlags = lib.optional headersOnly "generate-cxx-headers";
   installTargets = lib.optional headersOnly "install-cxx-headers";
 
diff --git a/pkgs/development/compilers/llvm/15/libcxxabi/default.nix b/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
index 3d5f875637fd..cccc76870206 100644
--- a/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/15/libcxxabi/default.nix
@@ -68,6 +68,11 @@ stdenv.mkDerivation rec {
     "-DLIBCXXABI_ENABLE_SHARED=OFF"
   ];
 
+  # On AArch64, GCC normally finds __aarch64_swp8_acq_rel and other symbols
+  # inside libgcc.a. But libcxxabi does not want to depend on libgcc.a
+  # (-nodefaultlibs). Embed atomics in libcxxabi.
+  NIX_CFLAGS_COMPILE = lib.optionals (stdenv.cc.isGNU && stdenv.isAarch64) [ "-mno-outline-atomics" ];
+
   preInstall = lib.optionalString stdenv.isDarwin ''
     for file in lib/*.dylib; do
       if [ -L "$file" ]; then continue; fi
