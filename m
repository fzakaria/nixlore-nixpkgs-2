From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] Make a whole bunch of stuff compile static, including the new freebsd bootstrap files
Date: Tue, 12 Sep 2023 18:29:09 +0000
Message-ID: <254801.patch.34fab14a5cca@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/34fab14a5ccad2c6a493a6da332a0d449ec58299
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/16/clang/default.nix       |   9 +-
 .../compilers/llvm/16/llvm/default.nix        |   6 +
 .../development/libraries/gettext/default.nix |   3 +
 .../libraries/libcxxrt/default.nix            |   4 +
 .../development/libraries/libxml2/default.nix |   5 +-
 pkgs/os-specific/bsd/freebsd/cp.nix           |   4 +
 pkgs/os-specific/bsd/freebsd/default.nix      |   1 +
 pkgs/os-specific/bsd/freebsd/libc.nix         |   3 +
 pkgs/stdenv/freebsd/bootstrap-files/bash.nix  |   7 +
 .../bootstrap-files/bootstrapFiles.nix        |  36 ++
 pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix |   7 +
 .../stdenv/freebsd/bootstrap-files/static.nix |  14 +
 pkgs/stdenv/freebsd/bootstrap-files/tar.nix   |   7 +
 pkgs/stdenv/freebsd/bootstrap-files/unxz.nix  |   7 +
 pkgs/stdenv/freebsd/default.nix               | 414 +++---------------
 .../freebsd/generate-bootstrap-files.sh       |  20 +
 pkgs/stdenv/freebsd/old.nix                   | 373 ++++++++++++++++
 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh |   6 +
 pkgs/top-level/all-packages.nix               |   2 +-
 19 files changed, 575 insertions(+), 353 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/cp.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/bash.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/static.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/tar.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/unxz.nix
 create mode 100755 pkgs/stdenv/freebsd/generate-bootstrap-files.sh
 create mode 100644 pkgs/stdenv/freebsd/old.nix
 create mode 100644 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh

diff --git a/pkgs/development/compilers/llvm/16/clang/default.nix b/pkgs/development/compilers/llvm/16/clang/default.nix
index 5f28e810f603..cd36566aaa89 100644
--- a/pkgs/development/compilers/llvm/16/clang/default.nix
+++ b/pkgs/development/compilers/llvm/16/clang/default.nix
@@ -1,9 +1,10 @@
 { lib, stdenv, llvm_meta
 , monorepoSrc, runCommand
-, substituteAll, cmake, ninja, libxml2, libllvm, version, python3
+, substituteAll, cmake, ninja, libxml2, libllvm, version, python3, zlib
 , buildLlvmTools
 , fixDarwinDylibNames
 , enableManpages ? false
+, enableTerminfo ? true
 }:
 
 let
@@ -44,6 +45,12 @@ let
       # `clang-pseudo-gen`: https://github.com/llvm/llvm-project/commit/cd2292ef824591cc34cc299910a3098545c840c7
       "-DCLANG_TIDY_CONFUSABLE_CHARS_GEN=${buildLlvmTools.libclang.dev}/bin/clang-tidy-confusable-chars-gen"
       "-DCLANG_PSEUDO_GEN=${buildLlvmTools.libclang.dev}/bin/clang-pseudo-gen"
+    ] ++ lib.optionals (!enableTerminfo) [
+      "-DLLVM_ENABLE_TERMINFO=OFF"
+    ] ++ lib.optionals (stdenv.hostPlatform.isStatic) [
+      # For unknown reasons, it will try to link the shared library by name during a static link
+      "-DZLIB_LIBRARY_RELEASE=${zlib}/lib/libz${stdenv.hostPlatform.extensions.staticLibrary}"
+      "-DCMAKE_SKIP_INSTALL_RPATH=ON"
     ];
 
     patches = [
diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
index 1890ed6e66f2..7df081a1996f 100644
--- a/pkgs/development/compilers/llvm/16/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/16/llvm/default.nix
@@ -30,6 +30,7 @@
   # broken for the armv7l builder
   && !stdenv.hostPlatform.isAarch
 , enablePolly ? true
+, enableTerminfo ? true
 }:
 
 let
@@ -318,9 +319,12 @@ in
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_ENABLE_DUMP=ON"
+  ] ++ optionals (!doCheck) [
+    "-DLLVM_INCLUDE_TESTS=OFF"
   ] ++ optionals stdenv.hostPlatform.isStatic [
     # Disables building of shared libs, -fPIC is still injected by cc-wrapper
     "-DLLVM_ENABLE_PIC=OFF"
+    "-DCMAKE_SKIP_INSTALL_RPATH=ON"
     "-DLLVM_BUILD_STATIC=ON"
     "-DLLVM_LINK_LLVM_DYLIB=off"
     # libxml2 needs to be disabled because the LLVM build system ignores its .la
@@ -369,6 +373,8 @@ in
         nativeInstallFlags
       ])
     )
+  ] ++ optionals (!enableTerminfo) [
+    "-DLLVM_ENABLE_TERMINFO=OFF"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
index 0222cb448045..40eb9a048cad 100644
--- a/pkgs/development/libraries/gettext/default.nix
+++ b/pkgs/development/libraries/gettext/default.nix
@@ -1,5 +1,6 @@
 { stdenv, lib, fetchurl, fetchpatch, libiconv, xz, bash
 , gnulib
+, enableStatic ? false
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -40,6 +41,8 @@ stdenv.mkDerivation rec {
     # own wchar.h file, which does not cope well with the system's
     # wchar.h and stddef.h (gcc-4.3 - glibc-2.9)
     "gl_cv_func_wcwidth_works=yes"
+  ] ++ lib.optionals (enableStatic) [
+    "--enable-static"
   ];
 
   postPatch = ''
diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
index be8be13602af..db4803752e73 100644
--- a/pkgs/development/libraries/libcxxrt/default.nix
+++ b/pkgs/development/libraries/libcxxrt/default.nix
@@ -13,10 +13,14 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ cmake ];
 
+  # NOTE: the libcxxrt readme advises against installing both the shared and static libraries.
+  # I (@rhelmot) have noticed that various static builds fail without the static library present, due to -lcxxrt.
+  # I don't know if the ecosystem will still work with only the staticlib.
   installPhase = ''
     mkdir -p $out/include $out/lib
     cp ../src/cxxabi.h $out/include
     cp lib/libcxxrt${stdenv.hostPlatform.extensions.library} $out/lib
+    cp lib/libcxxrt${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
   '';
 
   passthru = {
diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index f4a7c6f0e975..a3d0e7a73299 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -19,6 +19,7 @@
 , icu
 , enableShared ? !stdenv.hostPlatform.isMinGW && !stdenv.hostPlatform.isStatic
 , enableStatic ? !enableShared
+, splitStaticOutput ? enableShared && enableStatic
 , gnome
 }:
 
@@ -38,7 +39,7 @@ libxml = stdenv.mkDerivation rec {
 
   outputs = [ "bin" "dev" "out" "doc" ]
     ++ lib.optional pythonSupport "py"
-    ++ lib.optional (enableStatic && enableShared) "static";
+    ++ lib.optional (enableStatic && enableShared && splitStaticOutput) "static";
   outputMan = "bin";
 
   src = fetchurl {
@@ -111,7 +112,7 @@ libxml = stdenv.mkDerivation rec {
   postFixup = ''
     moveToOutput bin/xml2-config "$dev"
     moveToOutput lib/xml2Conf.sh "$dev"
-  '' + lib.optionalString (enableStatic && enableShared) ''
+  '' + lib.optionalString (enableStatic && enableShared && splitStaticOutput) ''
     moveToOutput lib/libxml2.a "$static"
   '';
 
diff --git a/pkgs/os-specific/bsd/freebsd/cp.nix b/pkgs/os-specific/bsd/freebsd/cp.nix
new file mode 100644
index 000000000000..e681a8a3b4b3
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/cp.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "bin/cp";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 75e2b88159ca..921fa53818c6 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -43,6 +43,7 @@ lib.makeScope newScope (self: with self; {
   rpcgen = callPackage ./rpcgen.nix ee;
   gencat = callPackage ./gencat.nix ee;
   libmd = callPackage ../../../development/libraries/libmd { };
+  cp = callPackage ./cp.nix ee;
 
   include = callPackage ./include.nix ee;
   csu = callPackage ./csu.nix ee;
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 1cbc8f70fee1..16a747257692 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -134,4 +134,7 @@ mkDerivation rec {
   '';
 
   meta.platforms = lib.platforms.freebsd;
+
+  # definitely a bad idea to enable stack protection on the stack protection initializers
+  hardeningDisable = [ "stackprotector" ];
 }
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bash.nix b/pkgs/stdenv/freebsd/bootstrap-files/bash.nix
new file mode 100644
index 000000000000..6abedd0c79c8
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bash.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-bash" {} "cp ${static.bash}/bin/bash $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
new file mode 100644
index 000000000000..c3423bae5d1c
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -0,0 +1,36 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  tar-all = name: pkgs: (runCommand name {} ''
+    tar -czf $out ${lib.concatStringsSep " " (lib.flatten (map (pkg: ["-C" pkg "."]) pkgs))}
+  '');
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  tar-all "${system}-bootstrap-files.tar.gz" ([
+    static.patchelf
+  ] ++ (with pkgs; [
+    bash
+    patch
+    diffutils
+    coreutils
+    findutils
+    gnutar
+    gawk
+    gnugrep
+    gnused
+    gzip
+    bzip2
+    xz
+    binutils-unwrapped
+    llvmPackages_16.clang-unwrapped
+
+    freebsd.libc
+    libiconv
+    zlib
+    libxml2
+    pcre2
+    libffi
+    ncurses
+    readline
+    llvmPackages_16.libllvm
+]))) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix b/pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix
new file mode 100644
index 000000000000..4e2b5b7bd587
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-mkdir" {} "cp ${static.coreutils}/bin/mkdir $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/static.nix b/pkgs/stdenv/freebsd/bootstrap-files/static.nix
new file mode 100644
index 000000000000..431d7eebf849
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/static.nix
@@ -0,0 +1,14 @@
+{ stdenvAdapters, pkgs }:
+let
+  stdenv = pkgs.stdenv;
+  platformStatic = stdenv.hostPlatform // { isStatic = true; };
+  stdenvStatic = (stdenvAdapters.makeStatic stdenv) // { hostPlatform = platformStatic; };
+  mkStatic = pkg: ((pkg.override { stdenv = stdenvStatic; }).overrideAttrs { hardeningDisable = [ "all" ]; });
+in
+  {
+    bash = mkStatic pkgs.bash;
+    patchelf = mkStatic pkgs.patchelf;
+    gnutar = mkStatic pkgs.gnutar;
+    xz = mkStatic pkgs.xz;
+    coreutils = (mkStatic pkgs.coreutils).override { gmpSupport = false; libiconv = pkgs.libiconvReal.override { enableStatic = true; }; };
+  }
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/tar.nix b/pkgs/stdenv/freebsd/bootstrap-files/tar.nix
new file mode 100644
index 000000000000..a1c728b6fd86
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/tar.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-tar" {} "cp ${static.gnutar}/bin/tar $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/unxz.nix b/pkgs/stdenv/freebsd/bootstrap-files/unxz.nix
new file mode 100644
index 000000000000..24cd5ee0378f
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/unxz.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-unxz" {} "cp ${static.xz}/bin/unxz $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index c41c28ddc904..197f725ed7e9 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -5,369 +5,85 @@
 assert crossSystem == localSystem;
 let inherit (localSystem) system;
   trivialBuilder = (import ./trivial-builder.nix);
+  all-bootstrap-urls-table = {
+    x86_64-freebsd14 = {
+      bash = {
+        url = "http://192.168.1.9:8000/v04k0p2b5ps86w56h70myaw4wcpf1a5b-x86_64-freebsd14-bash";
+        hash = "sha256-F0c3LT1XBl5g2eKsaj3Y8tXT0NnaKUb+qOV5y9U4Fis=";
+      };
+      mkdir = {
+        url = "http://192.168.1.9:8000/2r8n72xjqcx91jvzilw9yimbkvbcalbp-x86_64-freebsd14-mkdir";
+        hash = "sha256-Wje9u9mz5kiTNSoPvmvgGwxQRgLnBM+26jPadbUTkpg=";
+      };
+      tar = {
+        url = "http://192.168.1.9:8000/wb5q48dipl4p8f83rbgggcxab4n02r90-x86_64-freebsd14-tar";
+        hash = "sha256-NClJCZiW7p4rDllguiWthftS9TjwTWh5ZSe+7CMCSzs=";
+      };
+      unxz = {
+        url = "http://192.168.1.9:8000/gmqhzn12jd575xxxd59ic8g46m749g7j-x86_64-freebsd14-unxz";
+        hash = "sha256-yVPhB2tOwGP5aieKTJw+bXdNaM2ye8foo9SJkU3bgEY=";
+      };
+      bootstrapFiles = {
+        url = "http://192.168.1.9:8000/gkzdw7a5pb3xj1py6w0r7xfna597ksqy-x86_64-freebsd14-bootstrap-files.tar.gz";
+        hash = "sha256-SMFdhT6dKFmEcVw/p44u5T8FxVvvM43v7J7nZ7DAhMM=";
+      };
+    };
+  };
+  fetchurlBoot = import ../../build-support/fetchurl/boot.nix {
+    inherit system;
+  };
+  all-bootstrap-urls = all-bootstrap-urls-table.${localSystem.system};
+  all-bootstrap-files = lib.mapAttrs (_: v: fetchurlBoot v) all-bootstrap-urls;
 in
 [
-  ({}: rec {
-    __raw = true;
-    hostTools = derivation ({
-      inherit system;
-      name = "host-tools";
-      version = "9.9.9";
-      builder = ./host-bootstrap.sh;
-      args = ["curl" "bash" "objdump" "objcopy" "size" "strings" "as" "ar" "nm" "gprof" "dwp" "c++filt" "addr2line" "ranlib" "readelf" "elfedit"];
-      shellPath = "bash";
-      prefix = "";
-    });
+  ({}: let
+    bootstrap-tools = derivation {
+      name = "bootstrap-tools";
+      builder = all-bootstrap-files.bash;
+      args = [ ./unpack-bootstrap-files.sh ];
+      inherit (all-bootstrap-files) tar unxz mkdir bootstrapFiles;
+    };
 
+    fetchurl = import ../../build-support/fetchurl {
+      inherit lib;
+      stdenvNoCC = stdenv;
+      curl = bootstrap-tools;
+    };
     stdenv = import ../generic {
       name = "stdenv-freebsd-boot-0";
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
       inherit config;
-      initialPath = [ "/" "/usr" ];
-      shell = "${hostTools}/bin/bash";
+      shell = "${bootstrap-tools}/bin/bash";
       fetchurlBoot = fetchurl;
-      cc = null;
-      overrides = self: super: {
-        inherit fbworld hostTools;
-      };
-    };
-
-    fetchurl = import ../../build-support/fetchurl {
-      inherit lib;
-      stdenvNoCC = stdenv;
-      curl = hostTools;
-    };
-
-    fbworld-base = derivation (rec {
-      inherit system;
-      name = "fbworld-base";
-      pname = "fbworld-base";
-      version = "14.0-CURRENT";
-      rev = "d1d7a273707a50d4ad1691b2c4dbf645dfa253ea";
-      src = fetchurl {
-        url = "https://github.com/freebsd/freebsd-src/archive/${rev}.tar.gz";
-        sha256 = "sha256-D7pTkW4DLKqS/HxyERI/oUh+/Qh/5ri5Z3O5RcooUVI=";
-      };
-      dname = "freebsd-src-${rev}";
-      builder = ./world-builder.sh;
-    });
-    fbworld = derivation (rec {
-      inherit system;
-      name = "fbworld";
-      pname = "fbworld";
-      version = "14.0-CURRENT";
-      world = fbworld-base;
-      outputs = ["lib" "out" "dev" "outbin" "corebin" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
-      builder = ./world-patcher.sh;
-      patchelf = "${patchelf_}/bin/patchelf";
-      readelf = "${hostTools}/bin/readelf";
-    });
-
-    gmake = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "make";
-      ver = "4.3";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
-      sha256 = "06cfqzpqsvdnsxbysl5p2fgdgxgl9y4p7scpnrfa8z2zgkjdspz0";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
-    };
-    bash = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "bash";
-      ver = "4.4.18";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
-      sha256 = "08vz660768mnnax7n8d4d85jxafwdmsxsi7fh0hzvmafbvn9wkb0";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
-    };
-    coreutils = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "coreutils";
-      ver = "9.3";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "rbz8/omSNbceh2jc8HzVMlILf1T5qAZIQ/jRmakEu6o=";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-gmp"
-                        "--without-libpth-prefix"
-                      ];
-    };
-    findutils = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "findutils";
-      ver = "4.7.0";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "16kqz9yz98dasmj70jwf5py7jk558w96w0vgp3zf9xsqk3gzpzn5";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-gmp"
-                        "--without-libpth-prefix"
-                      ];
-    };
-    diffutils = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "diffutils";
-      ver = "3.7";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "09isrg0isjinv8c535nxsi1s86wfdfzml80dbw41dj9x3hiad9xk";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-libsigsegv-prefix"
-                      ];
-    };
-    grep = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "grep";
-      ver = "3.11";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "HbKu3eidDepCsW2VKPiUyNFdrk4ZC1muzHj1qVEnbqs=";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--disable-perl-regexp"
-                        "--without-libsegsegv-prefix"
-                      ];
-    };
-    patch = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "patch";
-      ver = "2.7.6";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "1zfqy4rdcy279vwn2z1kbv19dcfw25d2aqy9nzvdkq5bjzd0nqdc";
-    };
-    gawk = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "gawk";
-      ver = "5.0.1";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "15570p7g2x54asvr2fsc56sxzmm08fbk4mzpcs5n92fp9vq8cklf";
-      configureArgs = [ "--disable-nls"
-                        "--disable-mpfr"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-libsegsegv-prefix"
-                      ];
-    };
-    cpio = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "cpio";
-      ver = "2.13";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
-      sha256 = "126vyg4a8wcdwh6npgvxy6gq433bzgz3ph37hmjpycc4r7cp0x78";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
-      patches = [{
-        url = "https://git.savannah.gnu.org/cgit/cpio.git/patch/src/global.c?id=641d3f489cf6238bb916368d4ba0d9325a235afb";
-        sha256 = "ftJs4vYkybaIxqtfLy0NfpBnHZ2HGCRbAUHQLHm6cVs=";
-      }];
-    };
-    tar = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "tar";
-      ver = "1.34";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
-      sha256 = "A9kIz1doz+a3rViMkhxu0hrKv7K3m3iNEzBFNQdkeu0=";
-    };
-    sed = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "sed";
-      ver = "4.9";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "biJrcy4c1zlGStaGK9Ghq6QteYKSLaelNRljHSSXUYE=";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
-    };
-    cacert = fetchurl {
-      url = "https://curl.haxx.se/ca/cacert-2020-01-01.pem";
-      sha256 = "07q808n307gzaga93abpf6an7c3rd35p18psdc1dd83lspgp1xxd";
-      executable = false;
-    };
-    curl = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "curl";
-      ver = "7.68.0";
-      url = "https://curl.haxx.se/download/${name}-${ver}.tar.xz";
-      sha256 = "0nh3j90w6b97wqcgxjfq55qhkz9s38955fbhwzv2fsi7483j895p";
-      configureArgs = [ "--disable-nls"
-                        "--disable-ares"
-                        "--disable-debug"
-                        "--disable-ldap"
-                        "--disable-ldaps"
-                        "--disable-rtsp"
-                        "--disable-dict"
-                        "--disable-telnet"
-                        "--disable-tftp"
-                        "--disable-pop3"
-                        "--disable-imap"
-                        "--disable-smb"
-                        "--disable-smtp"
-                        "--disable-gopher"
-                        "--disable-manual"
-                        "--disable-verbose"
-                        "--disable-sspi"
-                        "--disable-tls-srp"
-                        "--disable-unix-sockets"
-                        "--without-brotli"
-                        "--without-gnutls"
-                        "--without-mbedtls"
-                        "--without-wolfssl"
-                        "--without-bearssl"
-                        "--without-libidn2"
-                        "--without-librtmp"
-                        "--without-nghttp2"
-                        "--with-ssl=/usr"
-                        "--with-ca-bundle=${cacert}"
-                      ];
-    };
-    zlib = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "zlib";
-      ver = "1.2.13";
-      url = "https://github.com/madler/zlib/releases/download/v${ver}/zlib-${ver}.tar.gz";
-      sha256 = "s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=";
-    };
-
-    binutils = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "binutils";
-      ver = "2.41";
-      url = "https://ftp.gnu.org/gnu/binutils/binutils-${ver}.tar.gz";
-      sha256 = "SNAKjcc6p9I5Sn3Aablhkdlejejw2m3JHaXM5lXCDkU=";
-      make = "${gmake}/bin/make";
-    };
-
-    patchelf_ = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "patchelf";
-      ver = "0.15.0";
-      url = "https://github.com/NixOS/${name}/releases/download/${ver}/${name}-${ver}.tar.bz2";
-      sha256 = "9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
-    };
-  })
-
-  (prevStage: rec {
-    inherit config overlays;
-
-    stdenv = import ../generic rec {
-        name = "stdenv-freebsd-boot-1";
-        inherit config;
-        initialPath = [ prevStage.coreutils prevStage.tar prevStage.findutils prevStage.gmake prevStage.sed prevStage.patchelf_ prevStage.grep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.fbworld.sh prevStage.fbworld.zip ];
-        extraNativeBuildInputs = [];
-        inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
-        shell = "${prevStage.bash}/bin/bash";
-        cc = import ../../build-support/cc-wrapper ({
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib;
+        name = "bootstrap-tools-cc-wrapper";
+        stdenvNoCC = stdenv;
+        libc = bootstrap-tools;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        gnugrep = bootstrap-tools;
+        coreutils = bootstrap-tools;
+        isClang = true;
+        bintools = import ../../build-support/bintools-wrapper {
           inherit lib;
-          name = "stdenv-freebsd-boot-1-cc-wrapper";
-          stdenvNoCC = prevStage.stdenv;
-          cc = prevStage.fbworld.cc;
-          libc = prevStage.fbworld.lib;
-          gnugrep = prevStage.grep;
-          coreutils = prevStage.coreutils;
+          stdenvNoCC = stdenv;
+          name = "bootstrap-tools-bintools-wrapper";
+          libc = bootstrap-tools;
+          propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
-          isClang = true;
-          bintools = import ../../build-support/bintools-wrapper {
-            inherit lib;
-            stdenvNoCC = prevStage.stdenv;
-            name = "stdenv-freebsd-boot-1-bintools-wrapper";
-            libc = prevStage.fbworld.lib;
-            propagateDoc = false;
-            nativeTools = false;
-            nativeLibc = false;
-            bintools = prevStage.binutils;
-            gnugrep = prevStage.grep;
-            coreutils = prevStage.coreutils;
-          };
-        });
-        fetchurlBoot = import ../../build-support/fetchurl {
-          inherit lib;
-          stdenvNoCC = stdenv;
-          curl = prevStage.hostTools;
-        };
-
-        overrides = self: super: ({
-          fbworld = prevStage.fbworld;
-          fetchurl = prevStage.fetchurl;
-        });
-      };
-  })
-
-  (prevStage: rec {
-    inherit config overlays;
-
-    stdenv = import ../generic rec {
-      name = "stdenv-freebsd";
-      inherit config;
-      extraNativeBuildInputs = [./unpack-source.sh];
-      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz (
-              prevStage.stdenv.mkDerivation {
-                name = "freebsd-cp";
-                fbworld = prevStage.fbworld.corebin;
-                phases = [ "installPhase" ];
-                installPhase = ''
-                  mkdir -p $out/bin
-                  cp $fbworld/bin/cp $out/bin/freebsd-cp
-                '';
-              }
-          ) ];
-      inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
-      shell = "${prevStage.bash}/bin/bash";
-      cc = (prevStage.gcc.overrideAttrs (self: super: {
-        setupHooks = super.setupHooks ++ [ ./cc-wrapper-setup-hook-hook.sh ];
-        gnused = prevStage.gnused;
-      })).override {
-        nixSupport = {
-          cc-ldflags = "--allow-shlib-undefined";
-          libcxx-cxxflags = "-isystem ${prevStage.fbworld}/usr/include/c++/v1";
-        };
-      };
-      fetchurlBoot = import ../../build-support/fetchurl {
-        inherit lib;
-        stdenvNoCC = stdenv;
-        curl = prevStage.curl;
-      };
-      overrides = self: super: let
-          stdenvNoAllow = stdenv.override {
-            cc = (prevStage.gcc.overrideAttrs (self: super: {
-              #name = "based-cc";
-              setupHooks = super.setupHooks ++ [ ./cc-wrapper-setup-hook-hook.sh ];
-              gnused = prevStage.gnused;
-            }));
-          };
-      in {
-        inherit (prevStage) fbworld coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash gzip bzip2 xz;
-        libkrb5 = prevStage.fbworld // { override = _: prevStage.fbworld; };
-        shadow = prevStage.fbworld.corebin;
-        # FreeBSD requires using --allow-shlib-undefined most of the time in order to link with libc,
-        # due to some exports (notably environ) not actually being provided by libc but instead being
-        # transitive dependencies to ld-elf.so (?)
-        # rust packages seem to sometimes use symbol linkage visibility that gcc rejects under
-        # --allow-shlib-undefined, so we must turn it off
-        # We must FURTHER not just use --no-allow-shlib-undefined, because rustc (?) will sometimes
-        # add it explicity
-        makeRustPlatform = super.makeRustPlatform.override {
-          callPackage = super.newScope { stdenv = stdenvNoAllow; buildPackages = super.buildPackages // { stdenv = stdenvNoAllow; }; };
+          bintools = bootstrap-tools;
+          gnugrep = bootstrap-tools;
+          coreutils = bootstrap-tools;
         };
+      });
+      overrides = self: super: {
+        inherit bootstrap-tools fetchurl;
       };
-      preHook =
-        ''
-          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
-          #export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
-        '';
     };
-  })
+  in { inherit config overlays stdenv; })
 ]
diff --git a/pkgs/stdenv/freebsd/generate-bootstrap-files.sh b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
new file mode 100755
index 000000000000..71733a6c4b19
--- /dev/null
+++ b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
@@ -0,0 +1,20 @@
+#!/bin/bash -e
+
+URL_BASE="${1-http://localhost:8000}"
+OUT_DIR="${2-.}"
+SELF_DIRNAME="$(dirname $(realpath $0))"
+export NIX_PATH="$SELF_DIRNAME/../../../.."
+
+for PLATFORM in x86_64-freebsd14; do
+    echo "    ${PLATFORM} = {"
+    for PROGRAM in bash mkdir tar unxz bootstrapFiles; do
+    STORE_PATH="$(nix-build --quiet --no-out-link --argstr system ${PLATFORM} ${SELF_DIRNAME}/bootstrap-files/${PROGRAM}.nix)"
+    BASENAME="$(basename $STORE_PATH)"
+    ln -sf "${STORE_PATH}" "${OUT_DIR}/${BASENAME}"
+    echo "      ${PROGRAM} = {"
+    echo "        url = \"${URL_BASE}/${BASENAME}\";"
+    echo "        hash = \"$(nix-hash --type sha256 --sri "$STORE_PATH")\";"
+    echo "      };"
+    done
+    echo "    };"
+done
diff --git a/pkgs/stdenv/freebsd/old.nix b/pkgs/stdenv/freebsd/old.nix
new file mode 100644
index 000000000000..c41c28ddc904
--- /dev/null
+++ b/pkgs/stdenv/freebsd/old.nix
@@ -0,0 +1,373 @@
+{ lib
+, localSystem, crossSystem, config, overlays, crossOverlays ? []
+}:
+
+assert crossSystem == localSystem;
+let inherit (localSystem) system;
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
+        inherit fbworld hostTools;
+      };
+    };
+
+    fetchurl = import ../../build-support/fetchurl {
+      inherit lib;
+      stdenvNoCC = stdenv;
+      curl = hostTools;
+    };
+
+    fbworld-base = derivation (rec {
+      inherit system;
+      name = "fbworld-base";
+      pname = "fbworld-base";
+      version = "14.0-CURRENT";
+      rev = "d1d7a273707a50d4ad1691b2c4dbf645dfa253ea";
+      src = fetchurl {
+        url = "https://github.com/freebsd/freebsd-src/archive/${rev}.tar.gz";
+        sha256 = "sha256-D7pTkW4DLKqS/HxyERI/oUh+/Qh/5ri5Z3O5RcooUVI=";
+      };
+      dname = "freebsd-src-${rev}";
+      builder = ./world-builder.sh;
+    });
+    fbworld = derivation (rec {
+      inherit system;
+      name = "fbworld";
+      pname = "fbworld";
+      version = "14.0-CURRENT";
+      world = fbworld-base;
+      outputs = ["lib" "out" "dev" "outbin" "corebin" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
+      builder = ./world-patcher.sh;
+      patchelf = "${patchelf_}/bin/patchelf";
+      readelf = "${hostTools}/bin/readelf";
+    });
+
+    gmake = trivialBuilder rec {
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
+      ver = "9.3";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "rbz8/omSNbceh2jc8HzVMlILf1T5qAZIQ/jRmakEu6o=";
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
+      ver = "3.11";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "HbKu3eidDepCsW2VKPiUyNFdrk4ZC1muzHj1qVEnbqs=";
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
+      ver = "4.9";
+      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
+      sha256 = "biJrcy4c1zlGStaGK9Ghq6QteYKSLaelNRljHSSXUYE=";
+      configureArgs = [ "--disable-nls"
+                        "--without-libintl-prefix"
+                        "--without-libiconv-prefix"
+                      ];
+    };
+    cacert = fetchurl {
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
+
+    binutils = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "binutils";
+      ver = "2.41";
+      url = "https://ftp.gnu.org/gnu/binutils/binutils-${ver}.tar.gz";
+      sha256 = "SNAKjcc6p9I5Sn3Aablhkdlejejw2m3JHaXM5lXCDkU=";
+      make = "${gmake}/bin/make";
+    };
+
+    patchelf_ = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "patchelf";
+      ver = "0.15.0";
+      url = "https://github.com/NixOS/${name}/releases/download/${ver}/${name}-${ver}.tar.bz2";
+      sha256 = "9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
+    };
+  })
+
+  (prevStage: rec {
+    inherit config overlays;
+
+    stdenv = import ../generic rec {
+        name = "stdenv-freebsd-boot-1";
+        inherit config;
+        initialPath = [ prevStage.coreutils prevStage.tar prevStage.findutils prevStage.gmake prevStage.sed prevStage.patchelf_ prevStage.grep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.fbworld.sh prevStage.fbworld.zip ];
+        extraNativeBuildInputs = [];
+        inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
+        shell = "${prevStage.bash}/bin/bash";
+        cc = import ../../build-support/cc-wrapper ({
+          inherit lib;
+          name = "stdenv-freebsd-boot-1-cc-wrapper";
+          stdenvNoCC = prevStage.stdenv;
+          cc = prevStage.fbworld.cc;
+          libc = prevStage.fbworld.lib;
+          gnugrep = prevStage.grep;
+          coreutils = prevStage.coreutils;
+          nativeTools = false;
+          nativeLibc = false;
+          isClang = true;
+          bintools = import ../../build-support/bintools-wrapper {
+            inherit lib;
+            stdenvNoCC = prevStage.stdenv;
+            name = "stdenv-freebsd-boot-1-bintools-wrapper";
+            libc = prevStage.fbworld.lib;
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
+        };
+
+        overrides = self: super: ({
+          fbworld = prevStage.fbworld;
+          fetchurl = prevStage.fetchurl;
+        });
+      };
+  })
+
+  (prevStage: rec {
+    inherit config overlays;
+
+    stdenv = import ../generic rec {
+      name = "stdenv-freebsd";
+      inherit config;
+      extraNativeBuildInputs = [./unpack-source.sh];
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz (
+              prevStage.stdenv.mkDerivation {
+                name = "freebsd-cp";
+                fbworld = prevStage.fbworld.corebin;
+                phases = [ "installPhase" ];
+                installPhase = ''
+                  mkdir -p $out/bin
+                  cp $fbworld/bin/cp $out/bin/freebsd-cp
+                '';
+              }
+          ) ];
+      inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
+      shell = "${prevStage.bash}/bin/bash";
+      cc = (prevStage.gcc.overrideAttrs (self: super: {
+        setupHooks = super.setupHooks ++ [ ./cc-wrapper-setup-hook-hook.sh ];
+        gnused = prevStage.gnused;
+      })).override {
+        nixSupport = {
+          cc-ldflags = "--allow-shlib-undefined";
+          libcxx-cxxflags = "-isystem ${prevStage.fbworld}/usr/include/c++/v1";
+        };
+      };
+      fetchurlBoot = import ../../build-support/fetchurl {
+        inherit lib;
+        stdenvNoCC = stdenv;
+        curl = prevStage.curl;
+      };
+      overrides = self: super: let
+          stdenvNoAllow = stdenv.override {
+            cc = (prevStage.gcc.overrideAttrs (self: super: {
+              #name = "based-cc";
+              setupHooks = super.setupHooks ++ [ ./cc-wrapper-setup-hook-hook.sh ];
+              gnused = prevStage.gnused;
+            }));
+          };
+      in {
+        inherit (prevStage) fbworld coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash gzip bzip2 xz;
+        libkrb5 = prevStage.fbworld // { override = _: prevStage.fbworld; };
+        shadow = prevStage.fbworld.corebin;
+        # FreeBSD requires using --allow-shlib-undefined most of the time in order to link with libc,
+        # due to some exports (notably environ) not actually being provided by libc but instead being
+        # transitive dependencies to ld-elf.so (?)
+        # rust packages seem to sometimes use symbol linkage visibility that gcc rejects under
+        # --allow-shlib-undefined, so we must turn it off
+        # We must FURTHER not just use --no-allow-shlib-undefined, because rustc (?) will sometimes
+        # add it explicity
+        makeRustPlatform = super.makeRustPlatform.override {
+          callPackage = super.newScope { stdenv = stdenvNoAllow; buildPackages = super.buildPackages // { stdenv = stdenvNoAllow; }; };
+        };
+      };
+      preHook =
+        ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          #export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
+    };
+  })
+]
diff --git a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
new file mode 100644
index 000000000000..4db9a3b2372e
--- /dev/null
+++ b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
@@ -0,0 +1,6 @@
+$mkdir -p $out
+$unxz <$bootstrapFiles | $tar -C $out -x
+for f in $out/bin/*; do
+    $out/bin/patchelf --set-rpath $out/lib --set-interpreter $out/libexec/ld-elf.so.? $f || true
+done
+$out/bin/cp $builder $mkdir $tar $unxz $out/bin
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ed6dd640bf9..8c2551aa514b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23186,7 +23186,7 @@ with pkgs;
   # We also provide `libiconvReal`, which will always be a standalone libiconv,
   # just in case you want it regardless of platform.
   libiconv =
-    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" "fblibc" ]
+    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" ]
       then libcIconv (if stdenv.hostPlatform != stdenv.buildPlatform
           then libcCross
         else if stdenv.cc.nativeLibc
