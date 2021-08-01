From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] gccNgPackages_11: make evaluate to a certain extent, flesh out
Date: Sun, 01 Aug 2021 18:21:13 +0000
Message-ID: <132343.patch.16d8e38562e8@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/16d8e38562e827eeaea491f875a90fb9682226be
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `builtins.attrNames gccNgPackages_11` now evaluates

* Added missing inputs

* Removed a bunch of clang-related things

  - clang-only packages: compiler-rt, libcxx, libcxxabi, openmp

  - useLLVM logic

  - stdenvs / cc-wrappers which are not applicable anymore

* Removed LLVM-specific relics like the default callPackage bindings,
  clean up default callPackage scopes for libraries and tools

* Add runtime libraries (may forgot some) to libraries set
---
 .../compilers/gcc-ng/11/default.nix           | 147 +++---------------
 1 file changed, 22 insertions(+), 125 deletions(-)

diff --git a/pkgs/development/compilers/gcc-ng/11/default.nix b/pkgs/development/compilers/gcc-ng/11/default.nix
index 615249415e29..4093cb3474b6 100644
--- a/pkgs/development/compilers/gcc-ng/11/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/default.nix
@@ -1,4 +1,7 @@
 { lowPrio, newScope, pkgs, lib, stdenv, cmake
+, fetchurl
+, wrapCCWith
+, overrideCC
 , preLibcCrossHeaders
 , buildGccTools # tools, but from the previous stage, for cross
 , targetGccLibraries # libraries, but from the next stage, for cross
@@ -31,164 +34,58 @@ let
   };
 
   tools = lib.makeExtensible (tools: let
-    callPackage = newScope (tools // { inherit stdenv cmake libxml2 python3 isl release_version version fetch buildGccTools; });
+    callPackage = newScope (tools // {
+      inherit stdenv version src buildGccTools gcc_tools_meta;
+    });
 
   in {
 
-    gcc-unwrapped = callPackage ./gcc {
-      inherit gcc_tools_meta;
-    };
+    gcc-unwrapped = callPackage ./gcc { };
 
-    gcc = if stdenv.cc.isClang then tools.libcxxGcc else tools.libstdcxxGcc;
+    # TODO: support libcxx? is there even an usecase for that?
+    gcc = tools.libstdcxxGcc;
 
     libstdcxxGcc = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
-      # libstdcxx is taken from gcc in an ad-hoc way in cc-wrapper.
-      libcxx = null;
-      extraPackages = [
-        targetGccLibraries.compiler-rt
-      ];
-      extraBuildCommands = mkExtraBuildCommands cc;
-    };
-
-    libcxxGcc = wrapCCWith rec {
-      cc = tools.gcc-unwrapped;
-      libcxx = targetGccLibraries.libcxx;
-      extraPackages = [
-        targetGccLibraries.libcxxabi
-        targetGccLibraries.compiler-rt
-      ];
-      extraBuildCommands = mkExtraBuildCommands cc;
-    };
-
-    # Below, is the LLVM bootstrapping logic. It handles building a
-    # fully LLVM toolchain from scratch. No GCC toolchain should be
-    # pulled in. As a consequence, it is very quick to build different
-    # targets provided by LLVM and we can also build for what GCC
-    # doesn’t support like LLVM. Probably we should move to some other
-    # file.
-
-    gccUseLLVM = wrapCCWith rec {
-      cc = tools.gcc-unwrapped;
-      libcxx = targetGccLibraries.libcxx;
-      bintools = bintools';
-      extraPackages = [
-        targetGccLibraries.libcxxabi
-        targetGccLibraries.compiler-rt
-      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
-        targetGccLibraries.libunwind
-      ];
-      extraBuildCommands = ''
-        echo "-rtlib=compiler-rt -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
-        echo "-B${targetGccLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
-      '' + lib.optionalString (!stdenv.targetPlatform.isWasm) ''
-        echo "--unwindlib=libunwind" >> $out/nix-support/cc-cflags
-      '' + lib.optionalString (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false) ''
-        echo "-lunwind" >> $out/nix-support/cc-ldflags
-      '' + lib.optionalString stdenv.targetPlatform.isWasm ''
-        echo "-fno-exceptions" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands cc;
+      libcxx = targetGccLibraries.libstdcxx;
     };
 
     gccNoLibstdcxx = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
       libcxx = null;
-      bintools = bintools';
-      extraPackages = [
-        targetGccLibraries.compiler-rt
-      ];
-      extraBuildCommands = ''
-        echo "-rtlib=compiler-rt" >> $out/nix-support/cc-cflags
-        echo "-B${targetGccLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
-        echo "-nostdlib++" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands cc;
+      bintools = bintools;
     };
 
     gccNoLibc = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
       libcxx = null;
       bintools = bintoolsNoLibc;
-      extraPackages = [
-        targetGccLibraries.compiler-rt
-      ];
-      extraBuildCommands = ''
-        echo "-rtlib=compiler-rt" >> $out/nix-support/cc-cflags
-        echo "-B${targetGccLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands cc;
-    };
-
-    gccNoCompilerRt = wrapCCWith rec {
-      cc = tools.gcc-unwrapped;
-      libcxx = null;
-      bintools = bintoolsNoLibc;
-      extraPackages = [ ];
-      extraBuildCommands = ''
-        echo "-nostartfiles" >> $out/nix-support/cc-cflags
-      '' + mkExtraBuildCommands0 cc;
     };
 
-    gccNoCompilerRtWithLibc = wrapCCWith rec {
-      cc = tools.gcc-unwrapped;
-      libcxx = null;
-      bintools = bintools';
-      extraPackages = [ ];
-      extraBuildCommands = mkExtraBuildCommands0 cc;
-    };
+    # TODO: gccNoLibgcc, gccNoLibgccWithLibc (if possible?)
 
   });
 
   libraries = lib.makeExtensible (libraries: let
-    callPackage = newScope (libraries // buildGccTools // { inherit stdenv cmake libxml2 python3 isl release_version version fetch; });
+    callPackage = newScope (libraries // buildGccTools // {
+      inherit stdenv version src gcc_libs_meta;
+    });
   in {
 
-    compiler-rt-libc = callPackage ./compiler-rt {
-      inherit llvm_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoCompilerRtWithLibc
-               else stdenv;
-    };
-
-    compiler-rt-no-libc = callPackage ./compiler-rt {
-      inherit llvm_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoCompilerRt
-               else stdenv;
-    };
+    stdenv = overrideCC stdenv buildGccTools.gcc;
 
-    # N.B. condition is safe because without useLLVM both are the same.
-    compiler-rt = if stdenv.hostPlatform.isAndroid
-      then libraries.compiler-rt-libc
-      else libraries.compiler-rt-no-libc;
+    libstdcxxStdenv = overrideCC stdenv buildGccTools.libstdcxxGcc;
 
-    stdenv = overrideCC stdenv buildGccTools.gcc;
+    libgcc = callPackage ./libgcc { };
 
-    libcxxStdenv = overrideCC stdenv buildGccTools.libcxxGcc;
+    libada = callPackage ./libada { };
 
-    libcxx = callPackage ./libcxx {
-      inherit llvm_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoLibstdcxx
-               else stdenv;
-    };
+    libgfortran = callPackage ./libgfortran { };
 
-    libcxxabi = callPackage ./libcxxabi {
-      inherit llvm_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoLibstdcxx
-               else stdenv;
-    };
+    libstdcxx = callPackage ./libstdcxx { };
 
-    libunwind = callPackage ./libunwind {
-      inherit llvm_meta;
-      inherit (buildGccTools) llvm;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoLibstdcxx
-               else stdenv;
-    };
+    # TODO add (gnu) libunwind here? can already be built separately aiui
 
-    openmp = callPackage ./openmp {
-      inherit llvm_meta;
-    };
   });
 
 in { inherit tools libraries; } // libraries // tools
