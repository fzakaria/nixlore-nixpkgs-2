From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] WIP, Can build gcc but not libgcc
Date: Sun, 01 Aug 2021 18:21:17 +0000
Message-ID: <132343.patch.dcd2a6b4ee27@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/dcd2a6b4ee27220559f436cba93c55b95f7efa1f
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc-ng/11/default.nix           | 124 ++++--------
 .../compilers/gcc-ng/11/gcc/default.nix       | 188 ++++++++++++++++++
 .../compilers/gcc-ng/11/libgcc/default.nix    |  58 +++---
 3 files changed, 261 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc-ng/11/gcc/default.nix

diff --git a/pkgs/development/compilers/gcc-ng/11/default.nix b/pkgs/development/compilers/gcc-ng/11/default.nix
index 569a088ddc16..3cec646ee453 100644
--- a/pkgs/development/compilers/gcc-ng/11/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/default.nix
@@ -1,5 +1,5 @@
 { lowPrio, newScope, pkgs, lib, stdenv
-, fetchurl, wrapCCWith, overrideCC
+, fetchzip, wrapCCWith, overrideCC
 , preLibcCrossHeaders
 , buildGccTools # tools, but from the previous stage, for cross
 , targetGccLibraries # libraries, but from the next stage, for cross
@@ -12,14 +12,25 @@
 }:
 
 let
-  version = "11.1.0";
+  version = "11.2.0";
 
-  src = fetchurl {
+  # fetchzip to unpack makes debug cycle much better
+  gcc_src = fetchzip {
     url = "mirror://gcc/releases/gcc-${version}/gcc-${version}.tar.xz";
-    sha256 = "1pwxrjhsymv90xzh0x42cxfnmhjinf2lnrrf3hj5jq1rm2w6yjjc";
+    sha256 = "0aj1l0wkdbd5l2h5qybw0i5nwqbhqx89klnp7m5mwr63gmjfxwmi";
   };
 
   gcc_meta = {
+    description = "GNU Compiler Collection";
+    longDescription = ''
+      The GNU Compiler Collection includes compiler front ends for C, C++,
+      Objective-C, Fortran, OpenMP for C/C++/Fortran, and Ada, as well as
+      libraries for these languages (libstdc++, libgomp,...).
+
+      GCC development is a part of the GNU Project, aiming to improve the
+      compiler used in the GNU system including the GNU/Linux variant.
+    '';
+    homepage = "https://gcc.gnu.org/";
     maintainers = with lib.maintainers; [ ericson231 sternenseemann ];
   };
   gcc_libs_meta = gcc_meta // {
@@ -32,7 +43,7 @@ let
   };
 
   tools = lib.makeExtensible (tools: let
-    callPackage = newScope (tools // { inherit src buildGccTools; });
+    callPackage = newScope (tools // { inherit version gcc_src buildGccTools; });
 
   mkExtraBuildCommands0 = _: "";
 
@@ -46,45 +57,39 @@ let
 
     gcc = if stdenv.cc.isClang then tools.libcxxGcc else tools.libstdcxxGcc;
 
-    libstdcxxGcc = wrapCCWith rec {
+    libcxxGcc = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
-      # libstdcxx is taken from gcc in an ad-hoc way in cc-wrapper.
-      libcxx = null;
       extraPackages = [
-        targetGccLibraries.compiler-rt
+        targetGccLibraries.libgcc
       ];
       extraBuildCommands = mkExtraBuildCommands cc;
     };
 
-    libcxxGcc = wrapCCWith rec {
+    libstdcxxGcc = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
-      libcxx = targetGccLibraries.libcxx;
+      libcxx = targetGccLibraries.libstdcxx;
       extraPackages = [
-        targetGccLibraries.libcxxabi
-        targetGccLibraries.compiler-rt
+        targetGccLibraries.libgcc
       ];
       extraBuildCommands = mkExtraBuildCommands cc;
     };
 
-    # Below, is the LLVM bootstrapping logic. It handles building a
-    # fully LLVM toolchain from scratch. No GCC toolchain should be
-    # pulled in. As a consequence, it is very quick to build different
-    # targets provided by LLVM and we can also build for what GCC
-    # doesn’t support like LLVM. Probably we should move to some other
-    # file.
+	# Below, is the GCC Next Gen bootstrapping logic. It handles building a
+	# fully GCC toolchain from scratch via Nix. No LLVM toolchain should be
+	# pulled in. We should deduplicate this bootstrapping with its LLVM
+	# equivalence one GCC "old gen" is gone.
 
-    gccUseLLVM = wrapCCWith rec {
+    gccUseGccNg = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
-      libcxx = targetGccLibraries.libcxx;
+      libcxx = targetGccLibraries.libstdcxx;
       extraPackages = [
-        targetGccLibraries.libcxxabi
-        targetGccLibraries.compiler-rt
+        targetGccLibraries.libgcc
       ] ++ lib.optionals (!stdenv.targetPlatform.isWasm) [
         targetGccLibraries.libunwind
       ];
       extraBuildCommands = ''
-        echo "-rtlib=compiler-rt -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
-        echo "-B${targetGccLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
+        echo "-rtlib=libgcc -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
+        echo "-B${targetGccLibraries.libgcc}/lib" >> $out/nix-support/cc-cflags
       '' + lib.optionalString (!stdenv.targetPlatform.isWasm) ''
         echo "--unwindlib=libunwind" >> $out/nix-support/cc-cflags
       '' + lib.optionalString (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false) ''
@@ -98,11 +103,11 @@ let
       cc = tools.gcc-unwrapped;
       libcxx = null;
       extraPackages = [
-        targetGccLibraries.compiler-rt
+        targetGccLibraries.libgcc
       ];
       extraBuildCommands = ''
-        echo "-rtlib=compiler-rt" >> $out/nix-support/cc-cflags
-        echo "-B${targetGccLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
+        echo "-rtlib=libgcc" >> $out/nix-support/cc-cflags
+        echo "-B${targetGccLibraries.libgcc}/lib" >> $out/nix-support/cc-cflags
         echo "-nostdlib++" >> $out/nix-support/cc-cflags
       '' + mkExtraBuildCommands cc;
     };
@@ -112,15 +117,15 @@ let
       libcxx = null;
       bintools = bintoolsNoLibc;
       extraPackages = [
-        targetGccLibraries.compiler-rt
+        targetGccLibraries.libgcc
       ];
       extraBuildCommands = ''
-        echo "-rtlib=compiler-rt" >> $out/nix-support/cc-cflags
-        echo "-B${targetGccLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
+        echo "-rtlib=libgcc" >> $out/nix-support/cc-cflags
+        echo "-B${targetGccLibraries.libgcc}/lib" >> $out/nix-support/cc-cflags
       '' + mkExtraBuildCommands cc;
     };
 
-    gccNoCompilerRt = wrapCCWith rec {
+    gccNoLibgcc = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
       libcxx = null;
       bintools = bintoolsNoLibc;
@@ -130,65 +135,22 @@ let
       '' + mkExtraBuildCommands0 cc;
     };
 
-    gccNoCompilerRtWithLibc = wrapCCWith rec {
-      cc = tools.gcc-unwrapped;
-      libcxx = null;
-      extraBuildCommands = mkExtraBuildCommands0 cc;
-    };
-
   });
 
   libraries = lib.makeExtensible (libraries: let
-    callPackage = newScope (libraries // buildGccTools // { inherit version src; });
+    callPackage = newScope (libraries // buildGccTools // { inherit version gcc_libs_meta gcc_src; });
   in {
 
-    compiler-rt-libc = callPackage ./compiler-rt {
-      inherit gcc_libs_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoCompilerRtWithLibc
-               else stdenv;
+    libgcc = callPackage ./libgcc {
+      stdenv = overrideCC stdenv buildGccTools.gccNoLibgcc;
     };
 
-    compiler-rt-no-libc = callPackage ./compiler-rt {
-      inherit gcc_libs_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoCompilerRt
-               else stdenv;
-    };
-
-    # N.B. condition is safe because without useLLVM both are the same.
-    compiler-rt = if stdenv.hostPlatform.isAndroid
-      then libraries.compiler-rt-libc
-      else libraries.compiler-rt-no-libc;
-
     stdenv = overrideCC stdenv buildGccTools.gcc;
 
-    libcxxStdenv = overrideCC stdenv buildGccTools.libcxxGcc;
-
-    libcxx = callPackage ./libcxx {
-      inherit gcc_libs_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoLibstdcxx
-               else stdenv;
-    };
-
-    libcxxabi = callPackage ./libcxxabi {
-      inherit gcc_libs_meta;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoLibstdcxx
-               else stdenv;
-    };
-
-    libunwind = callPackage ./libunwind {
-      inherit gcc_libs_meta;
-      inherit (buildGccTools) llvm;
-      stdenv = if stdenv.hostPlatform.useLLVM or false
-               then overrideCC stdenv buildGccTools.gccNoLibstdcxx
-               else stdenv;
-    };
+    libstdcxxStdenv = overrideCC stdenv buildGccTools.libstdcxxGcc;
 
-    openmp = callPackage ./openmp {
-      inherit gcc_libs_meta;
+    libstdcxx = callPackage ./libstdcxx {
+      stdenv = overrideCC stdenv buildGccTools.gccNoLibstdcxx;
     };
   });
 
diff --git a/pkgs/development/compilers/gcc-ng/11/gcc/default.nix b/pkgs/development/compilers/gcc-ng/11/gcc/default.nix
new file mode 100644
index 000000000000..e05c18b338d0
--- /dev/null
+++ b/pkgs/development/compilers/gcc-ng/11/gcc/default.nix
@@ -0,0 +1,188 @@
+{ lib, stdenv, targetPackages, fetchurl, fetchpatch
+, gcc_tools_meta, gcc_src, version
+
+, langAda ? false
+, langC ? true
+, langCC ? true
+, langD ? false
+, langFortran ? false
+, langGo ? false
+, langJava ? false
+, langObjC ? stdenv.targetPlatform.isDarwin
+, langObjCpp ? stdenv.targetPlatform.isDarwin
+
+, reproducibleBuild ? true
+, profiledCompiler ? false
+, langJit ? false
+, texinfo ? null
+, perl ? null # lib.optional, for texi2pod (then pod2man)
+, gmp, mpfr, libmpc, gettext, which, patchelf
+, libelf                      # lib.optional, for link-time optimizations (LTO)
+, isl ? null
+, zlib ? null
+, name ? "gcc"
+, gnused ? null
+, buildPackages
+}:
+
+# LTO needs libelf and zlib.
+assert libelf != null -> zlib != null;
+
+# Make sure we get GNU sed.
+assert stdenv.hostPlatform.isDarwin -> gnused != null;
+
+# The go frontend is written in c++
+assert langGo -> langCC;
+
+# profiledCompiler builds inject non-determinism in one of the compilation stages.
+# If turned on, we can't provide reproducible builds anymore
+assert reproducibleBuild -> profiledCompiler == false;
+
+let
+  inherit (stdenv) buildPlatform hostPlatform targetPlatform;
+in
+
+stdenv.mkDerivation ({
+  pname = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-"
+    + name;
+  inherit version;
+
+  src = gcc_src;
+
+  patches = [
+    ../../../gcc/no-sys-dirs.patch
+  ] ++ lib.optional langFortran ../../gcc/gfortran-driving.patch
+    ++ lib.optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
+      url = "https://github.com/fxcoudert/gcc/compare/releases/gcc-11.1.0...gcc-11.1.0-arm-20210504.diff";
+      sha256 = "sha256-JqCGJAfbOxSmkNyq49aFHteK/RFsCSLQrL9mzUCnaD0=";
+    })
+
+    # Obtain latest patch with ../../gcc/update-mcfgthread-patches.sh
+    ++ lib.optional targetPlatform.isMinGW ../../gcc/11/Added-mcf-thread-model-support-from-mcfgthread.patch;
+
+  # TODO someday avoid target-specific subdirs all over the place and split libs from binaries
+  outputs = [ "out" "dev" "man" "info" ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ texinfo which gettext ]
+    ++ lib.optional (perl != null) perl
+    ;
+
+  buildInputs = [
+    gmp mpfr libmpc libelf
+    #libiberty # TODO use prebuilt
+  ] ++ lib.optional (isl != null) isl
+    ++ lib.optional (zlib != null) zlib
+    # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
+    # "-i may not be used with stdin"), and `stdenvNative' doesn't provide it.
+    ++ lib.optional hostPlatform.isDarwin gnused
+    ;
+
+  enableParallelBuilding = true;
+
+  hardeningDisable = [
+    "format" # Some macro-indirect formatting in e.g. libcpp
+  ];
+
+  postUnpack = ''
+    mkdir -p ./build
+    buildRoot=$(readlink -e "./build")
+  '';
+
+  postPatch = ''
+    configureScripts=$(find . -name configure)
+    for configureScript in $configureScripts; do
+      patchShebangs $configureScript
+    done
+  ''
+  # This should kill all the stdinc frameworks that gcc and friends like to
+  # insert into default search paths.
+  + lib.optionalString hostPlatform.isDarwin ''
+    substituteInPlace gcc/config/darwin-c.c \
+      --replace 'if (stdinc)' 'if (0)'
+  '';
+
+  preConfigure =
+    # Don't built target libraries, because we want to build separately
+    ''
+      substituteInPlace configure \
+        --replace 'noconfigdirs=""' 'noconfigdirs="$noconfigdirs $target_libraries"'
+    ''
+    # HACK: if host and target config are the same, but the platforms are
+    # actually different we need to convince the configure script that it
+    # is in fact building a cross compiler although it doesn't believe it.
+    + lib.optionalString (targetPlatform.config == hostPlatform.config && targetPlatform != hostPlatform) ''
+      substituteInPlace configure --replace is_cross_compiler=no is_cross_compiler=yes
+    ''
+    # Cannot configure from src dir
+    + ''
+      cd $buildRoot
+      configureScript=../$sourceRoot/configure
+    '';
+
+  # Don't store the configure flags in the resulting executables.
+  postConfigure = ''
+    sed -e '/TOPLEVEL_CONFIGURE_ARGUMENTS=/d' -i Makefile
+  '';
+
+  # These flags confusingly control the runtime with GCC.
+  dontDisableStatic = true;
+
+  configurePlatforms = [ "build" "host" "target" ];
+
+  configureFlags = [
+    "--disable-dependency-tracking"
+    "--enable-fast-install"
+    "--disable-serial-configure"
+    "--disable-bootstrap"
+    "--disable-decimal-float"
+    "--disable-install-libiberty"
+    "--disable-multilib"
+    "--disable-nls"
+    "--disable-shared"
+    "--enable-plugin"
+    "--enable-plugins"
+    "--enable-languages=${
+      lib.concatStrings (lib.intersperse ","
+        (  lib.optional langC        "c"
+        ++ lib.optional langCC       "c++"
+        ++ lib.optional langD        "d"
+        ++ lib.optional langFortran  "fortran"
+        ++ lib.optional langJava     "java"
+        ++ lib.optional langAda      "ada"
+        ++ lib.optional langGo       "go"
+        ++ lib.optional langObjC     "objc"
+        ++ lib.optional langObjCpp   "obj-c++"
+        ++ lib.optional langJit      "jit"
+        )
+      )
+    }"
+    (lib.withFeature (isl != null) "isl")
+    "--without-headers"
+    "--with-gnu-as"
+    "--with-gnu-ld"
+    "--with-system-zlib"
+    "--without-included-gettext"
+    "--enable-linker-build-id"
+    "--with-multilib-list="
+  ];
+
+  postInstall = ''
+    moveToOutput "lib/gcc/${targetPlatform.config}/${version}/plugin/include" "$dev"
+  '';
+
+  passthru = {
+    inherit langC langCC langObjC langObjCpp langAda langFortran langGo version;
+    isGNU = true;
+  };
+
+  meta = gcc_tools_meta // {
+    description = gcc_tools_meta.description + " - compiler proper";
+  };
+}
+
+# // lib.optionalAttrs (targetPlatform != hostPlatform && targetPlatform.libc == "msvcrt" && crossStageStatic) {
+#   makeFlags = [ "all-gcc" "all-target-libgcc" ];
+#   installTargets = "install-gcc install-target-libgcc";
+# }
+)
diff --git a/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix b/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
index ab62fdf3fa20..cd13180611d1 100644
--- a/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/libgcc/default.nix
@@ -1,9 +1,9 @@
-{ lib, stdenvNoLibs, buildPackages
+{ lib, stdenv, buildPackages
 , gcc, glibc
 , libiberty
 }:
 
-stdenvNoLibs.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "libgcc-${version}";
   inherit (gcc.cc) src version;
 
@@ -13,6 +13,8 @@ stdenvNoLibs.mkDerivation rec {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ libiberty ];
 
+  enableParallelBuilding = true;
+
   postUnpack = ''
     mkdir -p ./build
     buildRoot=$(readlink -e "./build")
@@ -29,8 +31,8 @@ stdenvNoLibs.mkDerivation rec {
   # Drop in libiberty, as external builds are not expected
   + ''
     (
-      mkdir -p build-${stdenvNoLibs.buildPlatform.config}/libiberty/
-      cd build-${stdenvNoLibs.buildPlatform.config}/libiberty/
+      mkdir -p build-${stdenv.buildPlatform.config}/libiberty/
+      cd build-${stdenv.buildPlatform.config}/libiberty/
       ln -s ${buildPackages.libiberty}/lib/libiberty.a ./
     )
   ''
@@ -58,14 +60,14 @@ stdenvNoLibs.mkDerivation rec {
       export CXX=$CXX_FOR_BUILD
       export LD=$LD_FOR_BUILD
 
-      export AS_FOR_TARGET=${stdenvNoLibs.cc}/bin/$AS
-      export CC_FOR_TARGET=${stdenvNoLibs.cc}/bin/$CC
-      export CPP_FOR_TARGET=${stdenvNoLibs.cc}/bin/$CPP
-      export LD_FOR_TARGET=${stdenvNoLibs.cc.bintools}/bin/$LD
+      export AS_FOR_TARGET=${stdenv.cc}/bin/$AS
+      export CC_FOR_TARGET=${stdenv.cc}/bin/$CC
+      export CPP_FOR_TARGET=${stdenv.cc}/bin/$CPP
+      export LD_FOR_TARGET=${stdenv.cc.bintools}/bin/$LD
 
       export NIX_CFLAGS_COMPILE_FOR_BUILD+=' -DGENERATOR_FILE=1'
 
-      "$sourceRoot/../gcc/configure" $gccConfigureFlags
+      "$sourceRoot/../gcc/configure" $topLevelConfigureFlags
 
       sed -e 's,libgcc.mvars:.*$,libgcc.mvars:,' -i Makefile
 
@@ -83,8 +85,8 @@ stdenvNoLibs.mkDerivation rec {
   ''
   # Preparing to configure + build libgcc itself
   + ''
-    mkdir -p "$buildRoot/gcc/${stdenvNoLibs.hostPlatform.config}/libgcc"
-    cd "$buildRoot/gcc/${stdenvNoLibs.hostPlatform.config}/libgcc"
+    mkdir -p "$buildRoot/gcc/${stdenv.hostPlatform.config}/libgcc"
+    cd "$buildRoot/gcc/${stdenv.hostPlatform.config}/libgcc"
     configureScript=$sourceRoot/configure
     chmod +x "$configureScript"
 
@@ -94,22 +96,22 @@ stdenvNoLibs.mkDerivation rec {
     export CXX_FOR_BUILD=${buildPackages.stdenv.cc}/bin/$CXX_FOR_BUILD
     export LD_FOR_BUILD=${buildPackages.stdenv.cc.bintools}/bin/$LD_FOR_BUILD
 
-    export AS=${stdenvNoLibs.cc}/bin/$AS
-    export CC=${stdenvNoLibs.cc}/bin/$CC
-    export CPP=${stdenvNoLibs.cc}/bin/$CPP
-    export CXX=${stdenvNoLibs.cc}/bin/$CXX
-    export LD=${stdenvNoLibs.cc.bintools}/bin/$LD
+    export AS=${stdenv.cc}/bin/$AS
+    export CC=${stdenv.cc}/bin/$CC
+    export CPP=${stdenv.cc}/bin/$CPP
+    export CXX=${stdenv.cc}/bin/$CXX
+    export LD=${stdenv.cc.bintools}/bin/$LD
 
-    export AS_FOR_TARGET=${stdenvNoLibs.cc}/bin/$AS_FOR_TARGET
-    export CC_FOR_TARGET=${stdenvNoLibs.cc}/bin/$CC_FOR_TARGET
-    export CPP_FOR_TARGET=${stdenvNoLibs.cc}/bin/$CPP_FOR_TARGET
-    export LD_FOR_TARGET=${stdenvNoLibs.cc.bintools}/bin/$LD_FOR_TARGET
+    export AS_FOR_TARGET=${stdenv.cc}/bin/$AS_FOR_TARGET
+    export CC_FOR_TARGET=${stdenv.cc}/bin/$CC_FOR_TARGET
+    export CPP_FOR_TARGET=${stdenv.cc}/bin/$CPP_FOR_TARGET
+    export LD_FOR_TARGET=${stdenv.cc.bintools}/bin/$LD_FOR_TARGET
   '';
 
-  gccConfigureFlags = [
-    "--build=${stdenvNoLibs.buildPlatform.config}"
-    "--host=${stdenvNoLibs.buildPlatform.config}"
-    "--target=${stdenvNoLibs.hostPlatform.config}"
+  topLevelConfigureFlags = [
+    "--build=${stdenv.buildPlatform.config}"
+    "--host=${stdenv.buildPlatform.config}"
+    "--target=${stdenv.hostPlatform.config}"
 
     "--disable-bootstrap"
     "--disable-multilib" "--with-multilib-list="
@@ -128,7 +130,7 @@ stdenvNoLibs.mkDerivation rec {
     "--disable-vtable-verify"
 
     "--with-system-zlib"
-  ] ++ lib.optional (stdenvNoLibs.hostPlatform.libc == "glibc")
+  ] ++ lib.optional (stdenv.hostPlatform.libc == "glibc")
        "--with-glibc-version=${glibc.version}";
 
   configurePlatforms = [ "build" "host" ];
@@ -144,9 +146,9 @@ stdenvNoLibs.mkDerivation rec {
   makeFlags = [ "MULTIBUILDTOP:=../" ];
 
   postInstall = ''
-    moveToOutput "lib/gcc/${stdenvNoLibs.hostPlatform.config}/${version}/include" "$dev"
+    moveToOutput "lib/gcc/${stdenv.hostPlatform.config}/${version}/include" "$dev"
     mkdir -p "$out/lib" "$dev/include"
-    ln -s "$out/lib/gcc/${stdenvNoLibs.hostPlatform.config}/${version}"/* "$out/lib"
-    ln -s "$dev/lib/gcc/${stdenvNoLibs.hostPlatform.config}/${version}/include"/* "$dev/include/"
+    ln -s "$out/lib/gcc/${stdenv.hostPlatform.config}/${version}"/* "$out/lib"
+    ln -s "$dev/lib/gcc/${stdenv.hostPlatform.config}/${version}/include"/* "$dev/include/"
   '';
 }
