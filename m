From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Tue, 24 Jan 2023 20:19:11 +0000
Message-ID: <209536.c1402579137@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1402579137
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Et7f3 I fixed the Linux AArch64 build failures with this patch:
```diff
diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
index 7c970679223..b89ce3db0a3 100644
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
index 76cc87c6cf2..707ee90772a 100644
--- a/pkgs/development/compilers/llvm/15/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/15/libcxx/default.nix
@@ -73,6 +73,11 @@ stdenv.mkDerivation rec {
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
index 804acd6c745..b1e6a93881c 100644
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
```
