From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: update llvm on darwin to current
Date: Thu, 18 Mar 2021 10:04:26 +0000
Message-ID: <116700.c801791805@nixpkgs.nixlore.dev>
In-Reply-To: <116700@nixpkgs.nixlore.dev>
References: <116700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116700#issuecomment-801791805
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build this, I see failures in `llvmPackages_11.compiler-rt`:
```
fatal error: lipo: architecture specifed for fat input file: /tmp/nix-build-compiler-rt-11.1.0.drv-0/compiler-rt-11.1.0.src/build/lib/builtins/libclang_rt.cc_kext_i386_osx.a (architectures can't be specifed for fat input files)
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.cc_kext.dir/build.make:83: lib/darwin/libclang_rt.cc_kext.a] Error 1
make[1]: *** [CMakeFiles/Makefile2:1262: lib/builtins/CMakeFiles/clang_rt.cc_kext.dir/all] Error 2

[...]
fatal error: lipo: architecture specifed for fat input file: /tmp/nix-build-compiler-rt-11.1.0.drv-0/compiler-rt-11.1.0.src/build/lib/builtins/libclang_rt.builtins_i386_osx.a (architectures can't be specifed for fat input files)
make[2]: *** [lib/builtins/CMakeFiles/clang_rt.osx.dir/build.make:83: lib/darwin/libclang_rt.osx.a] Error 1
make[1]: *** [CMakeFiles/Makefile2:1318: lib/builtins/CMakeFiles/clang_rt.osx.dir/all] Error 2
```

Setting `DARWIN_osx_BUILTIN_ARCHS` seems to work around the problem, as in
```diff
diff --git a/pkgs/development/compilers/llvm/11/compiler-rt.nix b/pkgs/development/compilers/llvm/11/compiler-rt.nix
index c42e07eac4c..88a412f6cb4 100644
--- a/pkgs/development/compilers/llvm/11/compiler-rt.nix
+++ b/pkgs/development/compilers/llvm/11/compiler-rt.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation rec {
     "-DCMAKE_ASM_COMPILER_TARGET=${stdenv.hostPlatform.config}"
   ] ++ lib.optionals (stdenv.isDarwin) [
     "-DDARWIN_macosx_OVERRIDE_SDK_VERSION=ON"
-    "-DDARWIN_osx_ARCHS=${stdenv.hostPlatform.parsed.cpu.name}"
+    "-DDARWIN_osx_ARCHS=${stdenv.hostPlatform.darwinArch}"
+    "-DDARWIN_osx_BUILTIN_ARCHS=${stdenv.hostPlatform.darwinArch}"
   ] ++ lib.optionals (useLLVM || bareMetal || isMusl) [
     "-DCOMPILER_RT_BUILD_SANITIZERS=OFF"
     "-DCOMPILER_RT_BUILD_XRAY=OFF"
```
