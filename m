From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] many attempts
Date: Tue, 12 Sep 2023 18:28:54 +0000
Message-ID: <254801.patch.4fa90e7f5b15@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/4fa90e7f5b159ce7e1343544b2979ac6c3e20a90
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bintools-wrapper/default.nix              |   6 +-
 .../gcc/common/configure-flags.nix.orig       | 259 ++++++++++++
 .../development/compilers/rust/rustc.nix.orig | 252 ++++++++++++
 pkgs/stdenv/freebsd/bzip2-make.patch          |  11 +
 pkgs/stdenv/freebsd/default.nix               | 382 +++++++++--------
 pkgs/stdenv/freebsd/host-bootstrap.sh         |  11 +
 pkgs/stdenv/freebsd/old.nix                   | 387 ++++++++++++++++++
 pkgs/stdenv/freebsd/trivial-bootstrap.sh      |   0
 pkgs/stdenv/freebsd/trivial-builder.nix       |   6 +-
 pkgs/stdenv/freebsd/trivial-builder.sh        |   4 +-
 pkgs/stdenv/freebsd/world-builder.nix         |  14 +
 pkgs/stdenv/freebsd/world-builder.sh          |  10 +
 pkgs/stdenv/freebsd/world-patcher.sh          |  42 ++
 pkgs/stdenv/freebsd/world.nix                 |   0
 14 files changed, 1184 insertions(+), 200 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc/common/configure-flags.nix.orig
 create mode 100644 pkgs/development/compilers/rust/rustc.nix.orig
 create mode 100644 pkgs/stdenv/freebsd/bzip2-make.patch
 create mode 100755 pkgs/stdenv/freebsd/host-bootstrap.sh
 create mode 100644 pkgs/stdenv/freebsd/old.nix
 mode change 100644 => 100755 pkgs/stdenv/freebsd/trivial-bootstrap.sh
 create mode 100644 pkgs/stdenv/freebsd/world-builder.nix
 create mode 100755 pkgs/stdenv/freebsd/world-builder.sh
 create mode 100755 pkgs/stdenv/freebsd/world-patcher.sh
 create mode 100644 pkgs/stdenv/freebsd/world.nix

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 31be230a67ad..93b3eba72e00 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -113,7 +113,7 @@ let
     else if targetPlatform.isRiscV                    then "${sharedLibraryLoader}/lib/ld-linux-riscv*.so.1"
     else if targetPlatform.isLoongArch64              then "${sharedLibraryLoader}/lib/ld-linux-loongarch*.so.1"
     else if targetPlatform.isDarwin                   then "/usr/lib/dyld"
-    else if targetPlatform.isFreeBSD                  then "/libexec/ld-elf.so.1"
+    else if targetPlatform.isFreeBSD                  then "${sharedLibraryLoader}/libexec/ld-elf.so.1"
     else if lib.hasSuffix "pc-gnu" targetPlatform.config then "ld.so.1"
     else "";
 
@@ -329,6 +329,10 @@ stdenv.mkDerivation {
       echo "-arch ${targetPlatform.darwinArch}" >> $out/nix-support/libc-ldflags
     ''
 
+    + optionalString stdenv.targetPlatform.isFreeBSD ''
+      echo "-rpath ${libc_lib}/lib" >> $out/nix-support/libc-ldflags
+    ''
+
     ##
     ## GNU specific extra strip flags
     ##
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix.orig b/pkgs/development/compilers/gcc/common/configure-flags.nix.orig
new file mode 100644
index 000000000000..e90620fd4867
--- /dev/null
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix.orig
@@ -0,0 +1,259 @@
+{ lib, stdenv
+, targetPackages
+
+, withoutTargetLibc, libcCross
+, threadsCross
+, version
+
+, binutils, gmp, mpfr, libmpc, isl
+, cloog ? null
+
+, enableLTO
+, enableMultilib
+, enablePlugin
+, disableGdbPlugin ? !enablePlugin
+, enableShared
+
+, langC
+, langCC
+, langD ? false
+, langFortran
+, langJava ? false, javaAwtGtk ? false, javaAntlr ? null, javaEcj ? null
+, langAda ? false
+, langGo
+, langObjC
+, langObjCpp
+, langJit
+, disableBootstrap ? stdenv.targetPlatform != stdenv.hostPlatform
+}:
+
+assert !enablePlugin -> disableGdbPlugin;
+assert langJava -> lib.versionOlder version "7";
+
+# Note [Windows Exception Handling]
+# sjlj (short jump long jump) exception handling makes no sense on x86_64,
+# it's forcably slowing programs down as it produces a constant overhead.
+# On x86_64 we have SEH (Structured Exception Handling) and we should use
+# that. On i686, we do not have SEH, and have to use sjlj with dwarf2.
+# Hence it's now conditional on x86_32 (i686 is 32bit).
+#
+# ref: https://stackoverflow.com/questions/15670169/what-is-difference-between-sjlj-vs-dwarf-vs-seh
+
+
+let
+  inherit (stdenv)
+    buildPlatform hostPlatform targetPlatform;
+
+  # See https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1500550903
+  disableBootstrap' = disableBootstrap && !langFortran && !langGo;
+
+  crossMingw = targetPlatform != hostPlatform && targetPlatform.libc == "msvcrt";
+  crossDarwin = targetPlatform != hostPlatform && targetPlatform.libc == "libSystem";
+
+  targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform)
+                  "${stdenv.targetPlatform.config}-";
+
+  crossConfigureFlags =
+    # Ensure that -print-prog-name is able to find the correct programs.
+    [
+      "--with-as=${if targetPackages.stdenv.cc.bintools.isLLVM then binutils else targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-as"
+      "--with-ld=${targetPackages.stdenv.cc.bintools}/bin/${targetPlatform.config}-ld"
+    ]
+    ++ (if withoutTargetLibc then [
+      "--disable-libssp"
+      "--disable-nls"
+      "--without-headers"
+      "--disable-threads"
+      "--disable-libgomp"
+      "--disable-libquadmath"
+      (lib.enableFeature enableShared "shared")
+      "--disable-libatomic" # requires libc
+      "--disable-decimal-float" # requires libc
+      "--disable-libmpx" # requires libc
+    ] ++ lib.optionals crossMingw [
+      "--with-headers=${lib.getDev libcCross}/include"
+      "--with-gcc"
+      "--with-gnu-as"
+      "--with-gnu-ld"
+      "--disable-debug"
+      "--disable-win32-registry"
+      "--enable-hash-synchronization"
+      "--enable-libssp"
+      "--disable-nls"
+      # To keep ABI compatibility with upstream mingw-w64
+      "--enable-fully-dynamic-string"
+    ] ++ lib.optionals (crossMingw && targetPlatform.isx86_32) [
+      # See Note [Windows Exception Handling]
+      "--enable-sjlj-exceptions"
+      "--with-dwarf2"
+    ] else [
+      (if crossDarwin then "--with-sysroot=${lib.getLib libcCross}/share/sysroot"
+       else                "--with-headers=${lib.getDev libcCross}${libcCross.incdir or "/include"}")
+      "--enable-__cxa_atexit"
+      "--enable-long-long"
+      "--enable-threads=${if targetPlatform.isUnix then "posix"
+                          else if targetPlatform.isWindows then (threadsCross.model or "win32")
+                          else "single"}"
+      "--enable-nls"
+    ] ++ lib.optionals (targetPlatform.libc == "uclibc" || targetPlatform.libc == "musl") [
+      # libsanitizer requires netrom/netrom.h which is not
+      # available in uclibc.
+      "--disable-libsanitizer"
+    ] ++ lib.optional (targetPlatform.libc == "newlib" || targetPlatform.libc == "newlib-nano") "--with-newlib"
+      ++ lib.optional (targetPlatform.libc == "avrlibc") "--with-avrlibc"
+    );
+
+  configureFlags =
+    # Basic dependencies
+    [
+      "--with-gmp-include=${gmp.dev}/include"
+      "--with-gmp-lib=${gmp.out}/lib"
+      "--with-mpfr-include=${mpfr.dev}/include"
+      "--with-mpfr-lib=${mpfr.out}/lib"
+      "--with-mpc=${libmpc}"
+    ]
+<<<<<<< HEAD
+    ++ lib.optionals (!withoutTargetLibc) [
+      (if libcCross == null
+       then "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
+       else "--with-native-system-header-dir=${lib.getDev libcCross}${libcCross.incdir or "/include"}")
+=======
+    ++ lib.optionals (!crossStageStatic) [
+      (if libcCross != null
+       then "--with-native-system-header-dir=${lib.getDev libcCross}${libcCross.incdir or "/include"}"
+       else if stdenv.cc.nativeLibc
+       then "--with-native-system-header-dir=${stdenv.cc.nativePrefix}/include"
+       else "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
+      )
+>>>>>>> 2e5b72fdb (dunno where all this came from)
+      # gcc builds for cross-compilers (build != host) or cross-built
+      # gcc (host != target) always apply the offset prefix to disentangle
+      # target headers from build or host headers:
+      #     ${with_build_sysroot}${native_system_header_dir}
+      #  or ${test_exec_prefix}/${target_noncanonical}/sys-include
+      #  or ${with_sysroot}${native_system_header_dir}
+      # While native build (build == host == target) uses passed headers
+      # path as is:
+      #    ${with_build_sysroot}${native_system_header_dir}
+      #
+      # Nixpkgs uses flat directory structure for both native and cross
+      # cases. As a result libc headers don't get found for cross case
+      # and many modern features get disabled (libssp is used instead of
+      # target-specific implementations and similar). More details at:
+      #   https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186822355
+      #
+      # We pick "/" path to effectively avoid sysroot offset and make it work
+      # as a native case.
+      "--with-build-sysroot=/"
+    ]
+
+    # Basic configuration
+    ++ [
+      # Force target prefix. The behavior if `--target` and `--host`
+      # are specified is inconsistent: Sometimes specifying `--target`
+      # always causes a prefix to be generated, sometimes it's only
+      # added if the `--host` and `--target` differ. This means that
+      # sometimes there may be a prefix even though nixpkgs doesn't
+      # expect one and sometimes there may be none even though nixpkgs
+      # expects one (since not all information is serialized into the
+      # config attribute). The easiest way out of these problems is to
+      # always set the program prefix, so gcc will conform to our
+      # expectations.
+      "--program-prefix=${targetPrefix}"
+
+      (lib.enableFeature enableLTO "lto")
+      "--disable-libstdcxx-pch"
+      "--without-included-gettext"
+      "--with-system-zlib"
+      "--enable-static"
+      "--enable-languages=${
+        lib.concatStringsSep ","
+          (  lib.optional langC        "c"
+          ++ lib.optional langCC       "c++"
+          ++ lib.optional langD        "d"
+          ++ lib.optional langFortran  "fortran"
+          ++ lib.optional langJava     "java"
+          ++ lib.optional langAda      "ada"
+          ++ lib.optional langGo       "go"
+          ++ lib.optional langObjC     "objc"
+          ++ lib.optional langObjCpp   "obj-c++"
+          ++ lib.optionals crossDarwin [ "objc" "obj-c++" ]
+          ++ lib.optional langJit      "jit"
+          )
+      }"
+    ]
+
+    ++ (if (enableMultilib || targetPlatform.isAvr)
+      then ["--enable-multilib" "--disable-libquadmath"]
+      else ["--disable-multilib"])
+    ++ lib.optional (!enableShared) "--disable-shared"
+    ++ lib.singleton (lib.enableFeature enablePlugin "plugin")
+    # Libcc1 is the GCC cc1 plugin for the GDB debugger which is only used by gdb
+    ++ lib.optional disableGdbPlugin "--disable-libcc1"
+
+    # Support -m32 on powerpc64le/be
+    ++ lib.optional (targetPlatform.system == "powerpc64le-linux")
+      "--enable-targets=powerpcle-linux"
+    ++ lib.optional (targetPlatform.system == "powerpc64-linux")
+      "--enable-targets=powerpc-linux"
+
+    # Fix "unknown long double size, cannot define BFP_FMT"
+    ++ lib.optional (targetPlatform.isPower && targetPlatform.isMusl)
+      "--disable-decimal-float"
+
+    # Optional features
+    ++ lib.optional (isl != null) "--with-isl=${isl}"
+    ++ lib.optionals (lib.versionOlder version "5" && cloog != null) [
+      "--with-cloog=${cloog}"
+      "--disable-cloog-version-check"
+      "--enable-cloog-backend=isl"
+    ]
+
+    # Ada options, gcc can't build the runtime library for a cross compiler
+    ++ lib.optional langAda
+      (if hostPlatform == targetPlatform
+       then "--enable-libada"
+       else "--disable-libada")
+
+    # Java options
+    ++ lib.optionals langJava [
+      "--with-ecj-jar=${javaEcj}"
+
+      # Follow Sun's layout for the convenience of IcedTea/OpenJDK.  See
+      # <http://mail.openjdk.java.net/pipermail/distro-pkg-dev/2010-April/008888.html>.
+      "--enable-java-home"
+      "--with-java-home=\${prefix}/lib/jvm/jre"
+    ]
+    ++ lib.optional javaAwtGtk "--enable-java-awt=gtk"
+    ++ lib.optional (langJava && javaAntlr != null) "--with-antlr-jar=${javaAntlr}"
+
+    ++ import ../common/platform-flags.nix { inherit (stdenv)  targetPlatform; inherit lib; }
+    ++ lib.optionals (targetPlatform != hostPlatform) crossConfigureFlags
+    ++ lib.optional disableBootstrap' "--disable-bootstrap"
+
+    # Platform-specific flags
+    ++ lib.optional (targetPlatform == hostPlatform && targetPlatform.isx86_32) "--with-arch=${stdenv.hostPlatform.parsed.cpu.name}"
+    ++ lib.optional targetPlatform.isNetBSD "--disable-libssp" # Provided by libc.
+    ++ lib.optionals hostPlatform.isSunOS [
+      "--enable-long-long" "--enable-libssp" "--enable-threads=posix" "--disable-nls" "--enable-__cxa_atexit"
+      # On Illumos/Solaris GNU as is preferred
+      "--with-gnu-as" "--without-gnu-ld"
+    ]
+    ++ lib.optional (targetPlatform.libc == "musl")
+      # musl at least, disable: https://git.buildroot.net/buildroot/commit/?id=873d4019f7fb00f6a80592224236b3ba7d657865
+      "--disable-libmpx"
+    ++ lib.optionals (targetPlatform == hostPlatform && targetPlatform.libc == "musl") [
+      "--disable-libsanitizer"
+      "--disable-symvers"
+      "libat_cv_have_ifunc=no"
+      "--disable-gnu-indirect-function"
+    ]
+    ++ lib.optionals langJit [
+      "--enable-host-shared"
+    ]
+    ++ lib.optionals (langD) [
+      "--with-target-system-zlib=yes"
+    ]
+  ;
+
+in configureFlags
diff --git a/pkgs/development/compilers/rust/rustc.nix.orig b/pkgs/development/compilers/rust/rustc.nix.orig
new file mode 100644
index 000000000000..db5bdc945ba7
--- /dev/null
+++ b/pkgs/development/compilers/rust/rustc.nix.orig
@@ -0,0 +1,252 @@
+{ lib, stdenv, removeReferencesTo, pkgsBuildBuild, pkgsBuildHost, pkgsBuildTarget, targetPackages
+, llvmShared, llvmSharedForBuild, llvmSharedForHost, llvmSharedForTarget, llvmPackages
+, fetchurl, file, python3
+, darwin, cargo, cmake, rust, rustc
+, pkg-config, openssl, xz
+, libiconv
+, which, libffi
+, withBundledLLVM ? false
+, enableRustcDev ? true
+, version
+, sha256
+, patches ? []
+, fd
+, ripgrep
+, wezterm
+, firefox
+, thunderbird
+}:
+
+let
+  inherit (lib) optionals optional optionalString concatStringsSep;
+  inherit (darwin.apple_sdk.frameworks) Security;
+in stdenv.mkDerivation rec {
+  pname = "${targetPackages.stdenv.cc.targetPrefix}rustc";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://static.rust-lang.org/dist/rustc-${version}-src.tar.gz";
+    inherit sha256;
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  # rustc complains about modified source files otherwise
+  dontUpdateAutotoolsGnuConfigScripts = true;
+
+  # Running the default `strip -S` command on Darwin corrupts the
+  # .rlib files in "lib/".
+  #
+  # See https://github.com/NixOS/nixpkgs/pull/34227
+  #
+  # Running `strip -S` when cross compiling can harm the cross rlibs.
+  # See: https://github.com/NixOS/nixpkgs/pull/56540#issuecomment-471624656
+  stripDebugList = [ "bin" ];
+
+  # The Rust pkg-config crate does not support prefixed pkg-config executables[1],
+  # but it does support checking these idiosyncratic PKG_CONFIG_${TRIPLE}
+  # environment variables.
+  # [1]: https://github.com/rust-lang/pkg-config-rs/issues/53
+  "PKG_CONFIG_${builtins.replaceStrings ["-"] ["_"] (rust.toRustTarget stdenv.buildPlatform)}" =
+    "${pkgsBuildHost.stdenv.cc.targetPrefix}pkg-config";
+
+  NIX_LDFLAGS = toString (
+       # when linking stage1 libstd: cc: undefined reference to `__cxa_begin_catch'
+       optional (stdenv.isLinux && !withBundledLLVM) "--push-state --as-needed -lstdc++ --pop-state"
+    ++ optional (stdenv.isDarwin && !withBundledLLVM) "-lc++ -lc++abi"
+    ++ optional stdenv.isDarwin "-rpath ${llvmSharedForHost}/lib");
+
+  # Increase codegen units to introduce parallelism within the compiler.
+  RUSTFLAGS = "-Ccodegen-units=10";
+
+  # We need rust to build rust. If we don't provide it, configure will try to download it.
+  # Reference: https://github.com/rust-lang/rust/blob/master/src/bootstrap/configure.py
+  configureFlags = let
+    setBuild  = "--set=target.${rust.toRustTarget stdenv.buildPlatform}";
+    setHost   = "--set=target.${rust.toRustTarget stdenv.hostPlatform}";
+    setTarget = "--set=target.${rust.toRustTarget stdenv.targetPlatform}";
+    ccForBuild  = "${pkgsBuildBuild.targetPackages.stdenv.cc}/bin/${pkgsBuildBuild.targetPackages.stdenv.cc.targetPrefix}cc";
+    cxxForBuild = "${pkgsBuildBuild.targetPackages.stdenv.cc}/bin/${pkgsBuildBuild.targetPackages.stdenv.cc.targetPrefix}c++";
+    ccForHost  = "${pkgsBuildHost.targetPackages.stdenv.cc}/bin/${pkgsBuildHost.targetPackages.stdenv.cc.targetPrefix}cc";
+    cxxForHost = "${pkgsBuildHost.targetPackages.stdenv.cc}/bin/${pkgsBuildHost.targetPackages.stdenv.cc.targetPrefix}c++";
+    ccForTarget  = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc";
+    cxxForTarget = "${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}c++";
+  in [
+    "--release-channel=stable"
+    "--set=build.rustc=${rustc}/bin/rustc"
+    "--set=build.cargo=${cargo}/bin/cargo"
+    "--tools=rustc,rust-analyzer-proc-macro-srv"
+    "--enable-rpath"
+    "--enable-vendor"
+    "--build=${rust.toRustTargetSpec stdenv.buildPlatform}"
+    "--host=${rust.toRustTargetSpec stdenv.hostPlatform}"
+    # std is built for all platforms in --target.
+    "--target=${concatStringsSep "," ([
+      (rust.toRustTargetSpec stdenv.targetPlatform)
+
+    # (build!=target): When cross-building a compiler we need to add
+    # the build platform as well so rustc can compile build.rs
+    # scripts.
+    ] ++ optionals (stdenv.buildPlatform != stdenv.targetPlatform) [
+      (rust.toRustTargetSpec stdenv.buildPlatform)
+
+    # (host!=target): When building a cross-targeting compiler we
+    # need to add the host platform as well so rustc can compile
+    # build.rs scripts.
+    ] ++ optionals (stdenv.hostPlatform != stdenv.targetPlatform) [
+      (rust.toRustTargetSpec stdenv.hostPlatform)
+    ])}"
+
+    "${setBuild}.cc=${ccForBuild}"
+    "${setHost}.cc=${ccForHost}"
+    "${setTarget}.cc=${ccForTarget}"
+
+    "${setBuild}.linker=${ccForBuild}"
+    "${setHost}.linker=${ccForHost}"
+    "${setTarget}.linker=${ccForTarget}"
+
+    "${setBuild}.cxx=${cxxForBuild}"
+    "${setHost}.cxx=${cxxForHost}"
+    "${setTarget}.cxx=${cxxForTarget}"
+
+    "${setBuild}.crt-static=${lib.boolToString stdenv.buildPlatform.isStatic}"
+    "${setHost}.crt-static=${lib.boolToString stdenv.hostPlatform.isStatic}"
+    "${setTarget}.crt-static=${lib.boolToString stdenv.targetPlatform.isStatic}"
+  ] ++ optionals (!withBundledLLVM) [
+    "--enable-llvm-link-shared"
+    "${setBuild}.llvm-config=${llvmSharedForBuild.dev}/bin/llvm-config"
+    "${setHost}.llvm-config=${llvmSharedForHost.dev}/bin/llvm-config"
+    "${setTarget}.llvm-config=${llvmSharedForTarget.dev}/bin/llvm-config"
+  ] ++ optionals (stdenv.isLinux && !stdenv.targetPlatform.isRedox) [
+    "--enable-profiler" # build libprofiler_builtins
+  ] ++ optionals stdenv.buildPlatform.isMusl [
+    "${setBuild}.musl-root=${pkgsBuildBuild.targetPackages.stdenv.cc.libc}"
+  ] ++ optionals stdenv.hostPlatform.isMusl [
+    "${setHost}.musl-root=${pkgsBuildHost.targetPackages.stdenv.cc.libc}"
+  ] ++ optionals stdenv.targetPlatform.isMusl [
+    "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
+  ] ++ optionals (rust.IsNoStdTarget stdenv.targetPlatform) [
+    "--disable-docs"
+  ] ++ optionals (stdenv.isDarwin && stdenv.isx86_64) [
+    # https://github.com/rust-lang/rust/issues/92173
+    "--set rust.jemalloc"
+  ];
+
+  # The bootstrap.py will generated a Makefile that then executes the build.
+  # The BOOTSTRAP_ARGS used by this Makefile must include all flags to pass
+  # to the bootstrap builder.
+  postConfigure = ''
+    substituteInPlace Makefile \
+      --replace 'BOOTSTRAP_ARGS :=' 'BOOTSTRAP_ARGS := --jobs $(NIX_BUILD_CORES)'
+  '';
+
+  # the rust build system complains that nix alters the checksums
+  dontFixLibtool = true;
+
+  inherit patches;
+
+  postPatch = ''
+    patchShebangs src/etc
+
+    ${optionalString (!withBundledLLVM) "rm -rf src/llvm"}
+
+    # Useful debugging parameter
+    # export VERBOSE=1
+  '' + lib.optionalString (stdenv.targetPlatform.isMusl && !stdenv.targetPlatform.isStatic) ''
+    # Upstream rustc still assumes that musl = static[1].  The fix for
+    # this is to disable crt-static by default for non-static musl
+    # targets.
+    #
+    # Even though Cargo will build build.rs files for the build platform,
+    # cross-compiling _from_ musl appears to work fine, so we only need
+    # to do this when rustc's target platform is dynamically linked musl.
+    #
+    # [1]: https://github.com/rust-lang/compiler-team/issues/422
+    substituteInPlace compiler/rustc_target/src/spec/linux_musl_base.rs \
+        --replace "base.crt_static_default = true" "base.crt_static_default = false"
+  '' + lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) ''
+    # See https://github.com/jemalloc/jemalloc/issues/1997
+    # Using a value of 48 should work on both emulated and native x86_64-darwin.
+    export JEMALLOC_SYS_WITH_LG_VADDR=48
+  '';
+
+  # rustc unfortunately needs cmake to compile llvm-rt but doesn't
+  # use it for the normal build. This disables cmake in Nix.
+  dontUseCmakeConfigure = true;
+
+  depsBuildBuild = [ pkgsBuildHost.stdenv.cc pkg-config ];
+
+  nativeBuildInputs = [
+    file python3 rustc cmake
+    which libffi removeReferencesTo pkg-config xz
+  ];
+
+  buildInputs = [ openssl ]
+    ++ optionals stdenv.isDarwin [ libiconv Security ]
+    ++ optional (!withBundledLLVM) llvmShared;
+
+  outputs = [ "out" "man" "doc" ];
+  setOutputFlags = false;
+
+  postInstall = lib.optionalString enableRustcDev ''
+    # install rustc-dev components. Necessary to build rls, clippy...
+    python x.py dist rustc-dev
+    tar xf build/dist/rustc-dev*tar.gz
+    cp -r rustc-dev*/rustc-dev*/lib/* $out/lib/
+    rm $out/lib/rustlib/install.log
+    for m in $out/lib/rustlib/manifest-rust*
+    do
+      sort --output=$m < $m
+    done
+
+  '' + ''
+    # remove references to llvm-config in lib/rustlib/x86_64-unknown-linux-gnu/codegen-backends/librustc_codegen_llvm-llvm.so
+    # and thus a transitive dependency on ncurses
+    find $out/lib -name "*.so" -type f -exec remove-references-to -t ${llvmShared} '{}' '+'
+
+    # remove uninstall script that doesn't really make sense for Nix.
+    rm $out/lib/rustlib/uninstall.sh
+  '';
+
+  configurePlatforms = [];
+
+  enableParallelBuilding = true;
+
+  setupHooks = ./setup-hook.sh;
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  passthru = {
+    llvm = llvmShared;
+    inherit llvmPackages;
+    tests = {
+      inherit fd ripgrep wezterm;
+    } // lib.optionalAttrs stdenv.hostPlatform.isLinux { inherit firefox thunderbird; };
+  };
+
+  meta = with lib; {
+    homepage = "https://www.rust-lang.org/";
+    description = "A safe, concurrent, practical language";
+    maintainers = with maintainers; [ cstrahan globin havvy ] ++ teams.rust.members;
+    license = [ licenses.mit licenses.asl20 ];
+<<<<<<< HEAD
+    platforms = [
+      # Platforms with host tools from
+      # https://doc.rust-lang.org/nightly/rustc/platform-support.html
+      "x86_64-darwin" "i686-darwin" "aarch64-darwin"
+      "i686-freebsd13" "x86_64-freebsd13"
+      "x86_64-solaris"
+      "aarch64-linux" "armv6l-linux" "armv7l-linux" "i686-linux"
+      "loongarch64-linux" "mipsel-linux" "mips64el-linux"
+      "powerpc64-linux" "powerpc64le-linux" "riscv64-linux"
+      "s390x-linux" "x86_64-linux"
+      "aarch64-netbsd" "armv7l-netbsd" "i686-netbsd" "powerpc-netbsd"
+      "x86_64-netbsd"
+      "i686-openbsd" "x86_64-openbsd"
+      "i686-windows" "x86_64-windows"
+    ];
+=======
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.freebsd;
+>>>>>>> 1a42d9006 (whack freebsd with a stick)
+  };
+}
diff --git a/pkgs/stdenv/freebsd/bzip2-make.patch b/pkgs/stdenv/freebsd/bzip2-make.patch
new file mode 100644
index 000000000000..308bed7e900f
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bzip2-make.patch
@@ -0,0 +1,11 @@
+--- a/Makefile   2023-08-20 17:15:28.172279000 -0700
++++ b/Makefile   2023-08-20 17:15:34.293006000 -0700
+@@ -15,7 +15,7 @@
+ SHELL=/bin/sh
+
+ # To assist in cross-compiling
+-CC=gcc
++CC=clang
+ AR=ar
+ RANLIB=ranlib
+ LDFLAGS=
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 0b245a5385d6..ae820a356b3a 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -4,9 +4,57 @@
 
 assert crossSystem == localSystem;
 let inherit (localSystem) system;
-    fetchURL = import <nix/fetchurl.nix>;
-    trivialBuilder = (import ./trivial-builder.nix);
-    make = trivialBuilder rec {
+  trivialBuilder = (import ./trivial-builder.nix);
+in
+[
+  ({}: rec {
+    __raw = true;
+    hostTools = derivation ({
+      inherit system;
+      name = "host-tools";
+      version = "9.9.9";
+      builder = ./host-bootstrap.sh;
+      args = ["curl" "bash" "objdump" "objcopy" "size" "strings" "as" "ar" "nm" "gprof" "dwp" "c++filt" "addr2line" "ranlib" "readelf" "elfedit"];
+      shellPath = "bash";
+      prefix = "";
+    });
+
+    stdenv = import ../generic {
+      name = "stdenv-freebsd-boot-0";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      inherit config;
+      initialPath = [ "/" "/usr" ];
+      shell = "${hostTools}/bin/bash";
+      fetchurlBoot = fetchurl;
+      cc = null;
+      overrides = self: super: {
+        inherit world hostTools;
+      };
+    };
+
+    fetchurl = import ../../build-support/fetchurl {
+      inherit lib;
+      stdenvNoCC = stdenv;
+      curl = hostTools;
+    };
+
+    world = derivation (rec {
+      inherit system;
+      name = "world";
+      pname = "world";
+      version = "14.0-CURRENT";
+      rev = "d1d7a273707a50d4ad1691b2c4dbf645dfa253ea";
+      src = fetchurl {
+        url = "https://github.com/freebsd/freebsd-src/archive/${rev}.tar.gz";
+        sha256 = "sha256-D7pTkW4DLKqS/HxyERI/oUh+/Qh/5ri5Z3O5RcooUVI=";
+      };
+      dname = "freebsd-src-${rev}";
+      builder = ./world-builder.sh;
+    });
+
+    gmake = trivialBuilder rec {
       inherit (localSystem) system;
       name = "make";
       ver = "4.3";
@@ -31,9 +79,9 @@ let inherit (localSystem) system;
     coreutils = trivialBuilder rec {
       inherit (localSystem) system;
       name = "coreutils";
-      ver = "8.31";
+      ver = "9.3";
       url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "1zg9m79x1i2nifj4kb0waf9x3i5h6ydkypkjnbsb9rnwis8rqypz";
+      sha256 = "rbz8/omSNbceh2jc8HzVMlILf1T5qAZIQ/jRmakEu6o=";
       configureArgs = [ "--disable-nls"
                         "--without-libintl-prefix"
                         "--without-libiconv-prefix"
@@ -69,9 +117,9 @@ let inherit (localSystem) system;
     grep = trivialBuilder rec {
       inherit (localSystem) system;
       name = "grep";
-      ver = "3.4";
+      ver = "3.11";
       url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "1yy33kiwrxrwj2nxa4fg15bvmwyghqbs8qwkdvy5phm784f7brjq";
+      sha256 = "HbKu3eidDepCsW2VKPiUyNFdrk4ZC1muzHj1qVEnbqs=";
       configureArgs = [ "--disable-nls"
                         "--without-libintl-prefix"
                         "--without-libiconv-prefix"
@@ -124,15 +172,15 @@ let inherit (localSystem) system;
     sed = trivialBuilder rec {
       inherit (localSystem) system;
       name = "sed";
-      ver = "4.8";
+      ver = "4.9";
       url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "0cznxw73fzv1n3nj2zsq6nf73rvsbxndp444xkpahdqvlzz0r6zp";
+      sha256 = "biJrcy4c1zlGStaGK9Ghq6QteYKSLaelNRljHSSXUYE=";
       configureArgs = [ "--disable-nls"
                         "--without-libintl-prefix"
                         "--without-libiconv-prefix"
                       ];
     };
-    cacert = fetchURL rec {
+    cacert = fetchurl {
       url = "https://curl.haxx.se/ca/cacert-2020-01-01.pem";
       sha256 = "07q808n307gzaga93abpf6an7c3rd35p18psdc1dd83lspgp1xxd";
       executable = false;
@@ -181,207 +229,153 @@ let inherit (localSystem) system;
       url = "https://github.com/madler/zlib/releases/download/v${ver}/zlib-${ver}.tar.gz";
       sha256 = "s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=";
     };
-    bashExe = "${bash}/bin/bash";
-in
-[
-
-  ({}: {
-    __raw = true;
-
-    bootstrapTools = derivation ({
-      inherit system;
-      inherit make bash coreutils findutils
-        diffutils grep patch gawk cpio tar sed
-        curl zlib;
-
-      name = "trivial-bootstrap-tools";
-      version = "9.9.9";
-      builder = bashExe;
-      args = [ ./trivial-bootstrap.sh ];
-      buildInputs = [ make ];
-      mkdir = "/bin/mkdir";
-      ln = "/bin/ln";
-      outputs = [ "out" ];
-    } // lib.optionalAttrs config.contentAddressedByDefault {
-      __contentAddressed = true;
-      outputHashAlgo = "sha256";
-      outputHashMode = "recursive";
-    });
-  })
-
-  ({ bootstrapTools, ... }: rec {
-    __raw = true;
-
-    inherit bootstrapTools;
-
-    fetchurl = import ../../build-support/fetchurl {
-      inherit lib;
-      stdenvNoCC = stdenv;
-      curl = bootstrapTools;
-    };
 
-    stdenv = import ../generic {
-      name = "stdenv-freebsd-boot-1";
-      buildPlatform = localSystem;
-      hostPlatform = localSystem;
-      targetPlatform = localSystem;
-      inherit config;
-      initialPath = [ "/" "/usr" ];
-      shell = "${bootstrapTools}/bin/bash";
-      fetchurlBoot = fetchurl;
-      cc = null;
-      overrides = self: super: {
-      };
+    binutils = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "binutils";
+      ver = "2.41";
+      url = "https://ftp.gnu.org/gnu/binutils/binutils-${ver}.tar.gz";
+      sha256 = "SNAKjcc6p9I5Sn3Aablhkdlejejw2m3JHaXM5lXCDkU=";
+      make = "${gmake}/bin/make";
     };
-  })
 
-  (prevStage: {
-    __raw = true;
-
-    inherit (prevStage) bootstrapTools;
-
-    stdenv = import ../generic {
-      name = "stdenv-freebsd-boot-0";
-      inherit config;
-      initialPath = [ prevStage.bootstrapTools ];
-      inherit (prevStage.stdenv)
-        buildPlatform hostPlatform targetPlatform
-        shell;
-      fetchurlBoot = prevStage.fetchurl;
-      cc = null;
+    patchelf = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "patchelf";
+      ver = "0.15.0";
+      url = "https://github.com/NixOS/${name}/releases/download/${ver}/${name}-${ver}.tar.bz2";
+      sha256 = "9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
     };
-  })
-
-  (prevStage: {
-    inherit config overlays;
-    stdenv = import ../generic rec {
-      name = "stdenv-freebsd-boot-3";
-      inherit config;
-
-      inherit (prevStage.stdenv)
-        buildPlatform hostPlatform targetPlatform
-        initialPath shell fetchurlBoot;
-
-      cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
-        inherit lib;
-        name = "stdenv-freebsd-boot-3-cc-wrapper";
-        nativeTools  = true;
-        nativePrefix = "/usr";
-        nativeLibc   = true;
-        stdenvNoCC = prevStage.stdenv;
-        buildPackages = {
-          inherit (prevStage) stdenv;
-        };
-        cc = prevStage.bootstrapTools;
-        zlib = prevStage.bootstrapTools;
-        isClang      = true;
-        bintools = import ../../build-support/bintools-wrapper {
-          inherit lib;
-          stdenvNoCC = prevStage.stdenv;
-          name = "stdenv-freebsd-boot-3-bintools-wrapper";
-          nativeTools  = true;
-          nativeLibc   = true;
-          propagateDoc = false;
-          nativePrefix = "/usr";
-          bintools     = { name = "${name}-binutils";
-                           outPath = prevStage.bootstrapTools; };
-        };
-      };
 
-      preHook = "export NIX_NO_SELF_RPATH=1";
-
-      overrides = self: super: ({
-        bootstrapTools = prevStage.bootstrapTools;
-        bootstrapStdenv = prevStage.stdenv;
-      });
-    };
+    world-patched = derivation ({
+      inherit system world;
+      name = "world-patched";
+      pname = "world-patched";
+      version = "14.0-CURRENT";
+      builder = ./world-patcher.sh;
+      outputs = ["lib" "corebin" "etc" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
+      patchelf = "${patchelf}/bin/patchelf";
+      readelf = "${hostTools}/bin/readelf";
+    });
   })
 
-  (prevStage: {
+  (prevStage: rec {
     inherit config overlays;
-    stdenv  = import ../generic rec {
-      name = "stdenv-freebsd-boot-4";
-      inherit config;
-
-      inherit (prevStage.stdenv)
-        buildPlatform hostPlatform targetPlatform
-        initialPath shell fetchurlBoot;
 
-      cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
-        inherit lib;
-        name = "stdenv-freebsd-boot-4-cc-wrapper";
-        nativeTools  = false;
-        nativePrefix = "/usr";
-        nativeLibc   = true;
-        stdenvNoCC = prevStage.stdenv;
-        #buildPackages = {
-        #  inherit (prevStage) bootstrapStdenv;
-        #};
-        cc = prevStage.bootstrapTools;
-        zlib = prevStage.bootstrapTools;
-        isGNU      = false;
-        isClang    = true;
-        coreutils = prevStage.coreutils;
-        gnugrep = prevStage.gnugrep;
-        bintools = import ../../build-support/bintools-wrapper {
+    stdenv = import ../generic rec {
+        name = "stdenv-freebsd-boot-1";
+        inherit config;
+        initialPath = [ prevStage.coreutils prevStage.tar prevStage.findutils prevStage.gmake prevStage.sed prevStage.patchelf prevStage.grep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.world-patched.sh prevStage.world-patched.zip ];
+        extraNativeBuildInputs = [];
+        inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
+        shell = "${prevStage.bash}/bin/bash";
+        cc = import ../../build-support/cc-wrapper ({
           inherit lib;
-          name = "stdenv-freebsd-boot-4-bintools-wrapper";
+          name = "stdenv-freebsd-boot-1-cc-wrapper";
           stdenvNoCC = prevStage.stdenv;
-          nativeTools  = false;
-          nativeLibc   = true;
-          propagateDoc = false;
-          nativePrefix = "/usr";
-          bintools     = prevStage.binutils-unwrapped;
+          cc = prevStage.world-patched.cc;
+          libc = prevStage.world-patched.lib;
+          gnugrep = prevStage.grep;
           coreutils = prevStage.coreutils;
-          gnugrep = prevStage.gnugrep;
+          nativeTools = false;
+          nativeLibc = false;
+          isClang = true;
+          bintools = import ../../build-support/bintools-wrapper {
+            inherit lib;
+            stdenvNoCC = prevStage.stdenv;
+            name = "stdenv-freebsd-boot-1-bintools-wrapper";
+            libc = prevStage.world-patched.lib;
+            propagateDoc = false;
+            nativeTools = false;
+            nativeLibc = false;
+            bintools = prevStage.binutils;
+            gnugrep = prevStage.grep;
+            coreutils = prevStage.coreutils;
+          };
+        });
+        fetchurlBoot = import ../../build-support/fetchurl {
+          inherit lib;
+          stdenvNoCC = stdenv;
+          curl = prevStage.hostTools;
         };
-      };
 
-      preHook = "export NIX_NO_SELF_RPATH=1";
-    };
+        overrides = self: super: ({
+          world-patched = prevStage.world-patched;
+          curl = prevStage.hostTools;
+          fetchurl = prevStage.fetchurl;
+          xz = super.xz.overrideAttrs {
+            NIX_DEBUG=1;
+          };
+        });
+      };
   })
 
-  (prevStage: {
-    inherit config overlays;
-    stdenv  = import ../generic {
-      name = "stdenv-freebsd-boot-5";
-      inherit config;
+  #(prevStage: rec {
+  #  inherit config overlays;
 
-      inherit (prevStage.stdenv)
-        buildPlatform hostPlatform targetPlatform
-        initialPath shell fetchurlBoot;
+  #  stdenv = import ../generic rec {
+  #    name = "stdenv-freebsd-boot-2";
+  #    inherit config;
+  #    initialPath = [ prevStage.boot-coreutils prevStage.boot-tar ];
+  #    inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
+  #    shell = "${prevStage.hostTools}/bin/bash";
+  #    cc = import ../../build-support/cc-wrapper ({
+  #      inherit lib;
+  #      name = "stdenv-freebsd-boot-2-cc-wrapper";
+  #      stdenvNoCC = prevStage.stdenv;
+  #      cc = prevStage.world-patched;
+  #      libc = prevStage.world-patched;
+  #      coreutils = prevStage.world-patched;
+  #      gnugrep = prevStage.gnugrep;
+  #      nativeTools = false;
+  #      nativeLibc = false;
+  #      isClang = true;
+  #      #bintools = prevStage.bintools;
+  #      bintools = import ../../build-support/bintools-wrapper {
+  #        inherit lib;
+  #        stdenvNoCC = prevStage.stdenv;
+  #        name = "stdenv-freebsd-boot-2-bintools-wrapper";
+  #        libc = prevStage.world-patched;
+  #        propagateDoc = false;
+  #        nativeTools = false;
+  #        nativeLibc = false;
+  #        bintools = prevStage.bintools-unwrapped;
+  #        coreutils = prevStage.world-patched;
+  #        gnugrep = prevStage.grep;
+  #      };
+  #    });
+  #    fetchurlBoot = prevStage.curl;
+  #    overrides = self: super: {
+  #      inherit (prevStage) world-patched gnutgrep bintools;
+  #    };
+  #  };
+  #})
 
-      cc = prevStage.gcc;
-      #cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
-      #  inherit lib;
-      #  name = "stdenv-freebsd-boot-5-cc-wrapper";
-      #  nativeTools  = false;
-      #  nativePrefix = "/usr";
-      #  nativeLibc   = true;
-      #  stdenvNoCC = prevStage.stdenv;
-      #  #buildPackages = {
-      #  #  inherit (prevStage) bootstrapStdenv;
-      #  #};
-      #  cc = prevStage.gcc-unwrapped;
-      #  isGNU      = true;
-      #  isClang    = false;
-      #  coreutils = prevStage.coreutils;
-      #  gnugrep = prevStage.gnugrep;
-      #  bintools = import ../../build-support/bintools-wrapper {
-      #    inherit lib;
-      #    name = "stdenv-freebsd-boot-5-bintools-wrapper";
-      #    stdenvNoCC = prevStage.stdenv;
-      #    nativeTools  = false;
-      #    nativeLibc   = true;
-      #    propagateDoc = false;
-      #    nativePrefix = "/usr";
-      #    bintools     = prevStage.binutils-unwrapped;
-      #    coreutils = prevStage.coreutils;
-      #    gnugrep = prevStage.gnugrep;
-      #  };
-      #};
+  #(prevStage: rec {
+  #  inherit config overlays;
 
-      preHook = "export NIX_NO_SELF_RPATH=1";
-    };
-  })
+  #  stdenv = import ../generic rec {
+  #    name = "stdenv-freebsd";
+  #    inherit config;
+  #    initialPath = [ prevStage.world-patched ];
+  #    inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
+  #    shell = prevStage.bash;
+  #    cc = import ../../build-support/cc-wrapper ({
+  #      inherit lib;
+  #      name = "stdenv-freebsd-cc-wrapper";
+  #      stdenvNoCC = prevStage.stdenv;
+  #      cc = prevStage.world-patched;
+  #      libc = prevStage.world-patched;
+  #      coreutils = prevStage.world-patched;
+  #      gnugrep = prevStage.gnugrep;
+  #      nativeTools = false;
+  #      nativeLibc = false;
+  #      isClang = true;
+  #      bintools = prevStage.bintools;
+  #    });
+  #    fetchurlBoot = prevStage.curl;
+  #    overrides = self: super: {
+  #    };
+  #  };
+  #})
 ]
diff --git a/pkgs/stdenv/freebsd/host-bootstrap.sh b/pkgs/stdenv/freebsd/host-bootstrap.sh
new file mode 100755
index 000000000000..d9cdc2ec0694
--- /dev/null
+++ b/pkgs/stdenv/freebsd/host-bootstrap.sh
@@ -0,0 +1,11 @@
+#!/bin/sh
+
+set -x
+
+export PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin
+
+mkdir -p "$out/bin"
+
+for prog in "$@"; do
+    cp "$(which $prog)" "$out/bin/${prog#"$prefix"}"
+done
diff --git a/pkgs/stdenv/freebsd/old.nix b/pkgs/stdenv/freebsd/old.nix
new file mode 100644
index 000000000000..0b245a5385d6
--- /dev/null
+++ b/pkgs/stdenv/freebsd/old.nix
@@ -0,0 +1,387 @@
+{ lib
+, localSystem, crossSystem, config, overlays, crossOverlays ? []
+}:
+
+assert crossSystem == localSystem;
+let inherit (localSystem) system;
+    fetchURL = import <nix/fetchurl.nix>;
+    trivialBuilder = (import ./trivial-builder.nix);
+    make = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "make";
+      ver = "4.3";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
+      sha256 = "06cfqzpqsvdnsxbysl5p2fgdgxgl9y4p7scpnrfa8z2zgkjdspz0";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                      ];
+    };
+    bash = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "bash";
+      ver = "4.4.18";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
+      sha256 = "08vz660768mnnax7n8d4d85jxafwdmsxsi7fh0hzvmafbvn9wkb0";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                      ];
+    };
+    coreutils = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "coreutils";
+      ver = "8.31";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "1zg9m79x1i2nifj4kb0waf9x3i5h6ydkypkjnbsb9rnwis8rqypz";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                        "--without-gmp"
+                        "--without-libpth-prefix"
+                      ];
+    };
+    findutils = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "findutils";
+      ver = "4.7.0";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "16kqz9yz98dasmj70jwf5py7jk558w96w0vgp3zf9xsqk3gzpzn5";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                        "--without-gmp"
+                        "--without-libpth-prefix"
+                      ];
+    };
+    diffutils = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "diffutils";
+      ver = "3.7";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "09isrg0isjinv8c535nxsi1s86wfdfzml80dbw41dj9x3hiad9xk";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                        "--without-libsigsegv-prefix"
+                      ];
+    };
+    grep = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "grep";
+      ver = "3.4";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "1yy33kiwrxrwj2nxa4fg15bvmwyghqbs8qwkdvy5phm784f7brjq";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                        "--disable-perl-regexp"
+                        "--without-libsegsegv-prefix"
+                      ];
+    };
+    patch = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "patch";
+      ver = "2.7.6";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "1zfqy4rdcy279vwn2z1kbv19dcfw25d2aqy9nzvdkq5bjzd0nqdc";
+    };
+    gawk = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "gawk";
+      ver = "5.0.1";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "15570p7g2x54asvr2fsc56sxzmm08fbk4mzpcs5n92fp9vq8cklf";
+      configureArgs = [ "--disable-nls"
+                        "--disable-mpfr"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                        "--without-libsegsegv-prefix"
+                      ];
+    };
+    cpio = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "cpio";
+      ver = "2.13";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
+      sha256 = "126vyg4a8wcdwh6npgvxy6gq433bzgz3ph37hmjpycc4r7cp0x78";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                      ];
+      patches = [{
+        url = "https://git.savannah.gnu.org/cgit/cpio.git/patch/src/global.c?id=641d3f489cf6238bb916368d4ba0d9325a235afb";
+        sha256 = "ftJs4vYkybaIxqtfLy0NfpBnHZ2HGCRbAUHQLHm6cVs=";
+      }];
+    };
+    tar = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "tar";
+      ver = "1.34";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
+      sha256 = "A9kIz1doz+a3rViMkhxu0hrKv7K3m3iNEzBFNQdkeu0=";
+    };
+    sed = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "sed";
+      ver = "4.8";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "0cznxw73fzv1n3nj2zsq6nf73rvsbxndp444xkpahdqvlzz0r6zp";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                      ];
+    };
+    cacert = fetchURL rec {
+      url = "https://curl.haxx.se/ca/cacert-2020-01-01.pem";
+      sha256 = "07q808n307gzaga93abpf6an7c3rd35p18psdc1dd83lspgp1xxd";
+      executable = false;
+    };
+    curl = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "curl";
+      ver = "7.68.0";
+      url = "https://curl.haxx.se/download/${name}-${ver}.tar.xz";
+      sha256 = "0nh3j90w6b97wqcgxjfq55qhkz9s38955fbhwzv2fsi7483j895p";
+      configureArgs = [ "--disable-nls"
+                        "--disable-ares"
+                        "--disable-debug"
+                        "--disable-ldap"
+                        "--disable-ldaps"
+                        "--disable-rtsp"
+                        "--disable-dict"
+                        "--disable-telnet"
+                        "--disable-tftp"
+                        "--disable-pop3"
+                        "--disable-imap"
+                        "--disable-smb"
+                        "--disable-smtp"
+                        "--disable-gopher"
+                        "--disable-manual"
+                        "--disable-verbose"
+                        "--disable-sspi"
+                        "--disable-tls-srp"
+                        "--disable-unix-sockets"
+                        "--without-brotli"
+                        "--without-gnutls"
+                        "--without-mbedtls"
+                        "--without-wolfssl"
+                        "--without-bearssl"
+                        "--without-libidn2"
+                        "--without-librtmp"
+                        "--without-nghttp2"
+                        "--with-ssl=/usr"
+                        "--with-ca-bundle=${cacert}"
+                      ];
+    };
+    zlib = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "zlib";
+      ver = "1.2.13";
+      url = "https://github.com/madler/zlib/releases/download/v${ver}/zlib-${ver}.tar.gz";
+      sha256 = "s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=";
+    };
+    bashExe = "${bash}/bin/bash";
+in
+[
+
+  ({}: {
+    __raw = true;
+
+    bootstrapTools = derivation ({
+      inherit system;
+      inherit make bash coreutils findutils
+        diffutils grep patch gawk cpio tar sed
+        curl zlib;
+
+      name = "trivial-bootstrap-tools";
+      version = "9.9.9";
+      builder = bashExe;
+      args = [ ./trivial-bootstrap.sh ];
+      buildInputs = [ make ];
+      mkdir = "/bin/mkdir";
+      ln = "/bin/ln";
+      outputs = [ "out" ];
+    } // lib.optionalAttrs config.contentAddressedByDefault {
+      __contentAddressed = true;
+      outputHashAlgo = "sha256";
+      outputHashMode = "recursive";
+    });
+  })
+
+  ({ bootstrapTools, ... }: rec {
+    __raw = true;
+
+    inherit bootstrapTools;
+
+    fetchurl = import ../../build-support/fetchurl {
+      inherit lib;
+      stdenvNoCC = stdenv;
+      curl = bootstrapTools;
+    };
+
+    stdenv = import ../generic {
+      name = "stdenv-freebsd-boot-1";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      inherit config;
+      initialPath = [ "/" "/usr" ];
+      shell = "${bootstrapTools}/bin/bash";
+      fetchurlBoot = fetchurl;
+      cc = null;
+      overrides = self: super: {
+      };
+    };
+  })
+
+  (prevStage: {
+    __raw = true;
+
+    inherit (prevStage) bootstrapTools;
+
+    stdenv = import ../generic {
+      name = "stdenv-freebsd-boot-0";
+      inherit config;
+      initialPath = [ prevStage.bootstrapTools ];
+      inherit (prevStage.stdenv)
+        buildPlatform hostPlatform targetPlatform
+        shell;
+      fetchurlBoot = prevStage.fetchurl;
+      cc = null;
+    };
+  })
+
+  (prevStage: {
+    inherit config overlays;
+    stdenv = import ../generic rec {
+      name = "stdenv-freebsd-boot-3";
+      inherit config;
+
+      inherit (prevStage.stdenv)
+        buildPlatform hostPlatform targetPlatform
+        initialPath shell fetchurlBoot;
+
+      cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+        inherit lib;
+        name = "stdenv-freebsd-boot-3-cc-wrapper";
+        nativeTools  = true;
+        nativePrefix = "/usr";
+        nativeLibc   = true;
+        stdenvNoCC = prevStage.stdenv;
+        buildPackages = {
+          inherit (prevStage) stdenv;
+        };
+        cc = prevStage.bootstrapTools;
+        zlib = prevStage.bootstrapTools;
+        isClang      = true;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib;
+          stdenvNoCC = prevStage.stdenv;
+          name = "stdenv-freebsd-boot-3-bintools-wrapper";
+          nativeTools  = true;
+          nativeLibc   = true;
+          propagateDoc = false;
+          nativePrefix = "/usr";
+          bintools     = { name = "${name}-binutils";
+                           outPath = prevStage.bootstrapTools; };
+        };
+      };
+
+      preHook = "export NIX_NO_SELF_RPATH=1";
+
+      overrides = self: super: ({
+        bootstrapTools = prevStage.bootstrapTools;
+        bootstrapStdenv = prevStage.stdenv;
+      });
+    };
+  })
+
+  (prevStage: {
+    inherit config overlays;
+    stdenv  = import ../generic rec {
+      name = "stdenv-freebsd-boot-4";
+      inherit config;
+
+      inherit (prevStage.stdenv)
+        buildPlatform hostPlatform targetPlatform
+        initialPath shell fetchurlBoot;
+
+      cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+        inherit lib;
+        name = "stdenv-freebsd-boot-4-cc-wrapper";
+        nativeTools  = false;
+        nativePrefix = "/usr";
+        nativeLibc   = true;
+        stdenvNoCC = prevStage.stdenv;
+        #buildPackages = {
+        #  inherit (prevStage) bootstrapStdenv;
+        #};
+        cc = prevStage.bootstrapTools;
+        zlib = prevStage.bootstrapTools;
+        isGNU      = false;
+        isClang    = true;
+        coreutils = prevStage.coreutils;
+        gnugrep = prevStage.gnugrep;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib;
+          name = "stdenv-freebsd-boot-4-bintools-wrapper";
+          stdenvNoCC = prevStage.stdenv;
+          nativeTools  = false;
+          nativeLibc   = true;
+          propagateDoc = false;
+          nativePrefix = "/usr";
+          bintools     = prevStage.binutils-unwrapped;
+          coreutils = prevStage.coreutils;
+          gnugrep = prevStage.gnugrep;
+        };
+      };
+
+      preHook = "export NIX_NO_SELF_RPATH=1";
+    };
+  })
+
+  (prevStage: {
+    inherit config overlays;
+    stdenv  = import ../generic {
+      name = "stdenv-freebsd-boot-5";
+      inherit config;
+
+      inherit (prevStage.stdenv)
+        buildPlatform hostPlatform targetPlatform
+        initialPath shell fetchurlBoot;
+
+      cc = prevStage.gcc;
+      #cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+      #  inherit lib;
+      #  name = "stdenv-freebsd-boot-5-cc-wrapper";
+      #  nativeTools  = false;
+      #  nativePrefix = "/usr";
+      #  nativeLibc   = true;
+      #  stdenvNoCC = prevStage.stdenv;
+      #  #buildPackages = {
+      #  #  inherit (prevStage) bootstrapStdenv;
+      #  #};
+      #  cc = prevStage.gcc-unwrapped;
+      #  isGNU      = true;
+      #  isClang    = false;
+      #  coreutils = prevStage.coreutils;
+      #  gnugrep = prevStage.gnugrep;
+      #  bintools = import ../../build-support/bintools-wrapper {
+      #    inherit lib;
+      #    name = "stdenv-freebsd-boot-5-bintools-wrapper";
+      #    stdenvNoCC = prevStage.stdenv;
+      #    nativeTools  = false;
+      #    nativeLibc   = true;
+      #    propagateDoc = false;
+      #    nativePrefix = "/usr";
+      #    bintools     = prevStage.binutils-unwrapped;
+      #    coreutils = prevStage.coreutils;
+      #    gnugrep = prevStage.gnugrep;
+      #  };
+      #};
+
+      preHook = "export NIX_NO_SELF_RPATH=1";
+    };
+  })
+]
diff --git a/pkgs/stdenv/freebsd/trivial-bootstrap.sh b/pkgs/stdenv/freebsd/trivial-bootstrap.sh
old mode 100644
new mode 100755
diff --git a/pkgs/stdenv/freebsd/trivial-builder.nix b/pkgs/stdenv/freebsd/trivial-builder.nix
index 72b169d7b580..1f1c93ba987f 100644
--- a/pkgs/stdenv/freebsd/trivial-builder.nix
+++ b/pkgs/stdenv/freebsd/trivial-builder.nix
@@ -1,14 +1,14 @@
-{ system, name, ver, url, sha256, configureArgs ? [], executable ? false, patches ? [] } :
+{ system, name, ver, url, sha256, configureArgs ? [], executable ? false, patches ? [], make ? "make" } :
 
 let fetchURL = import <nix/fetchurl.nix>;
 
 in derivation {
-  inherit system configureArgs;
+  inherit system configureArgs make;
   name = "trivial-bootstrap-${name}-${ver}";
   dname = "${name}-${ver}";
   src = fetchURL {
     inherit url sha256 executable;
   };
   builder = ./trivial-builder.sh;
-  patches = builtins.map (patch: fetchURL ({ executable = false; } // patch)) patches;
+  patches = builtins.map (patch: if (builtins.isPath patch) then patch else fetchURL ({ executable = false; } // patch)) patches;
 }
diff --git a/pkgs/stdenv/freebsd/trivial-builder.sh b/pkgs/stdenv/freebsd/trivial-builder.sh
index 3dffe21d16f2..8d07459c7cae 100755
--- a/pkgs/stdenv/freebsd/trivial-builder.sh
+++ b/pkgs/stdenv/freebsd/trivial-builder.sh
@@ -10,5 +10,5 @@ for PATCH in $patches; do
 done
 mkdir -p $out/bin
 ./configure --prefix=$out $configureArgs
-make
-make install
+$make -j $NIX_BUILD_CORES
+$make install PREFIX=$out
diff --git a/pkgs/stdenv/freebsd/world-builder.nix b/pkgs/stdenv/freebsd/world-builder.nix
new file mode 100644
index 000000000000..d646e27d2123
--- /dev/null
+++ b/pkgs/stdenv/freebsd/world-builder.nix
@@ -0,0 +1,14 @@
+{ system, name, ver, url, sha256, configureArgs ? [], executable ? false, patches ? [] } :
+
+let fetchURL = import <nix/fetchurl.nix>;
+
+in derivation {
+  inherit system configureArgs;
+  name = "world-bootstrap-${name}-${ver}";
+  dname = "${name}-${ver}";
+  src = fetchURL {
+    inherit url sha256 executable;
+  };
+  builder = ./world-builder.sh;
+  patches = builtins.map (patch: fetchURL ({ executable = false; } // patch)) patches;
+}
diff --git a/pkgs/stdenv/freebsd/world-builder.sh b/pkgs/stdenv/freebsd/world-builder.sh
new file mode 100755
index 000000000000..1c6dc6da5c7c
--- /dev/null
+++ b/pkgs/stdenv/freebsd/world-builder.sh
@@ -0,0 +1,10 @@
+#!/bin/sh
+
+export PATH=/bin:/sbin:/usr/bin:/usr/sbin
+
+mkdir -p obj
+export MAKEOBJDIRPREFIX="$(realpath obj)"
+tar -zxvf $src
+cd $dname
+
+make world DESTDIR=$out -j $NIX_BUILD_CORES -DNO_ROOT CFLAGS.amd64=-fPIC MK_BOOT=no
diff --git a/pkgs/stdenv/freebsd/world-patcher.sh b/pkgs/stdenv/freebsd/world-patcher.sh
new file mode 100755
index 000000000000..b969e4f52967
--- /dev/null
+++ b/pkgs/stdenv/freebsd/world-patcher.sh
@@ -0,0 +1,42 @@
+#!/bin/sh
+
+export PATH=/bin:/sbin:/usr/bin:/usr/sbin
+
+mkdir -p $corebin/bin $etc/etc $lib/lib $lib/libexec $cc/bin $sh/bin $zip/bin
+
+tar -C $world/bin -c . | tar -C $corebin/bin -x
+tar -C $world/sbin -c . | tar -C $corebin/bin -x
+tar -C $world/usr/bin -c . | tar -C $corebin/bin -x
+tar -C $world/usr/sbin -c . | tar -C $corebin/bin -x
+tar -C $world/etc -c . | tar -C $etc/etc -x
+tar -C $world/lib -c . | tar -C $lib/lib -x
+tar -C $world/usr/lib -c . | tar -C $lib/lib -x
+tar -C $world/libexec -c . | tar -C $lib/libexec -x
+
+chmod -R +w $corebin
+find $corebin -type f | while read FILE; do
+    INTERPRETER="$($patchelf --print-interpreter $FILE 2>/dev/null)"
+    if [ -n "$INTERPRETER" ]; then
+        INTERPRETER="$(echo "$INTERPRETER" | sed -e "s,^/libexec/,$lib/libexec/,")"
+        $patchelf --set-interpreter $INTERPRETER --set-rpath $lib/lib $FILE
+    fi
+    SHEBANG="$(head -n1 $FILE)"
+    if [ "$(echo "$SHEBANG" | cut -c -2)" = '#!' ]; then
+        TEMP=$(mktemp)
+        SHEBANG='#!'"$(echo "$SHEBANG" | cut -c 3- | sed -e "s,^/bin/,$corebin/bin/," -e "s,^/usr/bin/,$corebin/bin/," -e "s,^/sbin/,$corebin/bin/," -e "s,^/usr/sbin/,$corebin/bin/,")"
+        echo "$SHEBANG" >$TEMP
+        tail +2 $FILE >>$TEMP
+        mv $TEMP $FILE
+        chmod +x $FILE
+    fi
+done
+
+for f in cc clang clang++ ld ld.lld cpp ar; do
+    mv $corebin/bin/$f $cc/bin
+done
+for f in sh; do
+    mv $corebin/bin/$f $sh/bin
+done
+for f in gzip bzip2 xz gunzip unxz bzip2recover minigzip xzcat xzdec xzdiff xzegrep xzfgrep xzgrep xzless; do
+    mv $corebin/bin/$f $zip/bin
+done
diff --git a/pkgs/stdenv/freebsd/world.nix b/pkgs/stdenv/freebsd/world.nix
new file mode 100644
index 000000000000..e69de29bb2d1
