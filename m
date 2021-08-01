From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] gccNgPackages.{libatomic, libstdcxx}: Simplify and improve
Date: Sun, 01 Aug 2021 18:21:28 +0000
Message-ID: <132343.patch.b94915768328@nixpkgs.nixlore.dev>
In-Reply-To: <132343@nixpkgs.nixlore.dev>
References: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343/commits/b94915768328531721aa36f3dd14292ea5fe2cfe
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, libstdcxx doesn't link, evidentally because inconsistent
`-fPIC`.
---
 .../gcc-ng/11/custom-threading-model.patch    |   8 +-
 .../compilers/gcc-ng/11/default.nix           |  14 ++-
 .../compilers/gcc-ng/11/libatomic/default.nix |  35 ++----
 .../compilers/gcc-ng/11/libstdcxx/default.nix | 106 +++++-------------
 .../libstdcxx/disable-multilib-harder.patch   |  12 ++
 5 files changed, 66 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc-ng/11/libstdcxx/disable-multilib-harder.patch

diff --git a/pkgs/development/compilers/gcc-ng/11/custom-threading-model.patch b/pkgs/development/compilers/gcc-ng/11/custom-threading-model.patch
index 9b8a647b052e..163a08c42743 100644
--- a/pkgs/development/compilers/gcc-ng/11/custom-threading-model.patch
+++ b/pkgs/development/compilers/gcc-ng/11/custom-threading-model.patch
@@ -1,5 +1,5 @@
 diff --git a/config/gthr.m4 b/config/gthr.m4
-index 4b937306ad0..7b7ca2575db 100644
+index 4b937306ad0..754e622f159 100644
 --- a/config/gthr.m4
 +++ b/config/gthr.m4
 @@ -5,6 +5,35 @@ dnl Public License, this file may be distributed as part of a program
@@ -21,11 +21,11 @@ index 4b937306ad0..7b7ca2575db 100644
 +		 runtime library])],,
 +[with_threads=''])
 +
-+if test x"$with_threads" = x"yes"; then
++if test x"$with_threads" = x'yes'; then
 +    AC_MSG_ERROR([Cannot pass bare --with-threads, must pass explicit --with-threads=MODEL])
-+elif test x"$with_threads" = xno; then
++elif test x"$with_threads" = x'no'; then
 +    target_thread_file=single
-+elif test x"$with_threads" = ''; then
++elif test x"$with_threads" = x''; then
 +    AC_MSG_CHECKING([for thread model used by GCC])
 +    target_thread_file=`$CC -v 2>&1 | sed -n 's/^Thread model: //p'`
 +    AC_MSG_RESULT([$target_thread_file])
diff --git a/pkgs/development/compilers/gcc-ng/11/default.nix b/pkgs/development/compilers/gcc-ng/11/default.nix
index 3b26d458e308..627310457729 100644
--- a/pkgs/development/compilers/gcc-ng/11/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/default.nix
@@ -98,6 +98,18 @@ let
     };
 
     gccNoLibstdcxx = wrapCCWith rec {
+      cc = tools.gcc-unwrapped;
+      libcxx = null;
+      extraPackages = [
+        targetGccLibraries.libgcc
+      ];
+      extraBuildCommands = ''
+        echo "-B${targetGccLibraries.libgcc}/lib" >> $out/nix-support/cc-cflags
+        echo "-B${targetGccLibraries.libatomic}/lib" >> $out/nix-support/cc-cflags
+      '' + mkExtraBuildCommands cc;
+    };
+
+    gccNoLibatomic = wrapCCWith rec {
       cc = tools.gcc-unwrapped;
       libcxx = null;
       extraPackages = [
@@ -148,7 +160,7 @@ let
 
     libatomic = callPackage ./libatomic {
       # TODO should libatomic be built before or after libc?
-      stdenv = overrideCC stdenv buildGccTools.gccNoLibstdcxx;
+      stdenv = overrideCC stdenv buildGccTools.gccNoLibatomic;
     };
 
     libgfortran = callPackage ./libgfortran { };
diff --git a/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix b/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix
index af7aa368cfee..dfd630494f2e 100644
--- a/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/libatomic/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, buildPackages
+{ lib, stdenv
 , gcc_src, version
-, autoreconfHook269, libiberty
+, autoreconfHook269
 }:
 
 stdenv.mkDerivation rec {
@@ -17,42 +17,25 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ autoreconfHook269 libiberty ];
+  nativeBuildInputs = [ autoreconfHook269 ];
 
   enableParallelBuilding = true;
 
-  #postUnpack = ''
-  #  mkdir -p ./build
-  #  buildRoot=$(readlink -e "./build")
-  #'';
-
   postPatch = ''
-    sourceRoot=$(readlink -e "./libatomic")
-    configureScript=$sourceRoot/configure
+    sourceRoot=$(readlink -e "./${pname}")
     cd $sourceRoot
 
-    sed -i 's/AM_ENABLE_MULTILIB(/AM_ENABLE_MULTILIB(NOPE/' configure.ac
+    sed -i \
+      -e 's/AM_ENABLE_MULTILIB(/AM_ENABLE_MULTILIB(NOPE/' \
+      configure.ac
   '';
 
   configurePlatforms = [ "build" "host" ];
   configureFlags = [
     "--disable-dependency-tracking"
-    #"--with-threads=single"
-    # $CC cannot link binaries, let alone run then
+    "--with-toolexeclibdir=${builtins.placeholder "out" + "/lib"}"
+    #"--with-threads=posix"
     "cross_compiling=true"
     "--disable-multilib"
-    ## Do not have dynamic linker without libc
-    #"--enable-static"
-    #"--disable-shared"
   ];
-
-  makeFlags = [ "MULTIBUILDTOP:=../" ];
-
-  postInstall = ''
-    moveToOutput "lib/gcc/${stdenv.hostPlatform.config}/${version}/include" "$dev"
-    mkdir -p "$out/lib" "$dev/include"
-    ln -s "$out/lib/gcc/${stdenv.hostPlatform.config}/${version}"/* "$out/lib"
-    ln -s "$dev/lib/gcc/${stdenv.hostPlatform.config}/${version}/include"/* "$dev/include/"
-  '';
 }
diff --git a/pkgs/development/compilers/gcc-ng/11/libstdcxx/default.nix b/pkgs/development/compilers/gcc-ng/11/libstdcxx/default.nix
index 66c60959469f..f4c64ec1d4ba 100644
--- a/pkgs/development/compilers/gcc-ng/11/libstdcxx/default.nix
+++ b/pkgs/development/compilers/gcc-ng/11/libstdcxx/default.nix
@@ -1,101 +1,51 @@
 { lib, stdenv
-, fetchurl, fetchpatch, flex, bison, file
 , gcc_src, version
+, autoreconfHook269, gettext
 }:
 
 stdenv.mkDerivation rec {
-  pname = "libstdc++";
+  pname = "libstdc++-v3";
   inherit version;
 
   src = gcc_src;
 
   patches = [
     ../custom-threading-model.patch
+    ./disable-multilib-harder.patch
   ];
 
   outputs = [ "out" "dev" ];
 
   strictDeps = true;
 
-  postPatch = ''
-    # fix build issue with recent gcc
-    sed -i "s#O_CREAT#O_CREAT, 0666#" gcc/collect2.c
-
-    # No fixincludes
-    sed -i -e 's@\./fixinc\.sh@-c true@' gcc/Makefile.in
-  '';
-
-  preConfigure = ''
-    mkdir ../build
-    cd ../build
-    configureScript=../$sourceRoot/configure
-  '';
-
-  preBuild = ''
-    # libstdc++ needs this; otherwise it will use /lib/cpp, which is a Bad
-    # Thing.
-    export CPP="gcc -E"
-
-    # Use *real* header files, otherwise a limits.h is generated
-    # that does not include Glibc's limits.h (notably missing
-    # SSIZE_MAX, which breaks the build).
-    export NIX_FIXINC_DUMMY="$(cat $NIX_CC/nix-support/orig-libc-dev)/include"
-
-    # The path to the Glibc binaries such as `crti.o'.
-    glibc_libdir="$(cat $NIX_CC/nix-support/orig-libc)/lib"
-
-    # Figure out what extra flags to pass to the gcc compilers
-    # being generated to make sure that they use our glibc.
-    EXTRA_FLAGS="-I$NIX_FIXINC_DUMMY $(cat $NIX_CC/nix-support/libc-crt1-cflags) $(cat $NIX_CC/nix-support/libc-cflags) -O2"
+  nativeBuildInputs = [ autoreconfHook269 gettext ];
 
-    extraLDFlags="-L$glibc_libdir -rpath $glibc_libdir $(cat $NIX_BINTOOLS/nix-support/libc-ldflags) $(cat $NIX_BINTOOLS/nix-support/libc-ldflags-before)"
-    for i in $extraLDFlags; do
-      EXTRA_FLAGS="$EXTRA_FLAGS -Wl,$i"
-    done
+  enableParallelBuilding = true;
 
-    # CFLAGS_FOR_TARGET are needed for the libstdc++ configure script to find
-    # the startfiles.
-    # FLAGS_FOR_TARGET are needed for the target libraries to receive the -Bxxx
-    # for the startfiles.
-    makeFlagsArray=( \
-      "''${makeFlagsArray[@]}" \
-      NATIVE_SYSTEM_HEADER_DIR="$NIX_FIXINC_DUMMY" \
-      SYSTEM_HEADER_DIR="$NIX_FIXINC_DUMMY" \
-      CFLAGS_FOR_BUILD="$EXTRA_FLAGS" \
-      CFLAGS_FOR_TARGET="$EXTRA_FLAGS" \
-      CXXFLAGS_FOR_BUILD="$EXTRA_FLAGS" \
-      CXXFLAGS_FOR_TARGET="$EXTRA_FLAGS" \
-      FLAGS_FOR_TARGET="$EXTRA_FLAGS" \
-      LDFLAGS_FOR_BUILD="$EXTRA_FLAGS" \
-      LDFLAGS_FOR_TARGET="$EXTRA_FLAGS" \
-      BOOT_CFLAGS="$EXTRA_FLAGS" \
-      BOOT_LDFLAGS="$EXTRA_FLAGS"
-      )
-  '';
-
-  hardeningDisable = [ "format" ];
-
-  nativeBuildInputs = [ flex bison file ];
-
-  configureFlags = [ "--disable-multilib" "--enable-__cxa-atexit" "--enable-threads=posix" "--enable-languages=c++" "--enable-clocale=gnu" ];
-
-  buildFLags = [ "all-target-libstdc++-v3" ];
-
-  installFlags = [ "install-target-libstdc++-v3" ];
+  postPatch = ''
+    sourceRoot=$(readlink -e "./${pname}")
+    cd $sourceRoot
 
-  postInstall = ''
-    # Remove includefiles and libs provided by gcc
-    shopt -s extglob
-    rm -rf $out/{bin,include,share,man,info}
-    rm -f $out/lib/*.a
-    rm -rf $out/lib/!(libstdc++*)
+    sed -i \
+      -e 's/AM_ENABLE_MULTILIB(/AM_ENABLE_MULTILIB(NOPE/' \
+      -e 's#glibcxx_toolexeclibdir=no#glibcxx_toolexeclibdir=${builtins.placeholder "out" + "/libexec"}#' \
+      configure.ac
   '';
 
-  meta = with lib; {
-    homepage = "https://gcc.gnu.org/";
-    license = licenses.lgpl3Plus;
-    description = "GNU Compiler Collection, version ${version} -- C++ standard library";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
-  };
+  configurePlatforms = [ "build" "host" ];
+  configureFlags = [
+    "--disable-dependency-tracking"
+    "--with-toolexeclibdir=${builtins.placeholder "out" + "/lib"}"
+    #"--with-threads=posix"
+    "cross_compiling=true"
+    "--disable-multilib"
+
+    "--enable-clocale=gnu"
+    "--disable-libstdcxx-pch"
+    "--disable-vtable-verify"
+    "--enable-libstdcxx-visibility"
+    "--with-default-libstdcxx-abi=new"
+  ] ++ lib.optional stdenv.hostPlatform.isMusl [
+    "libat_cv_have_ifunc=no"
+  ];
 }
diff --git a/pkgs/development/compilers/gcc-ng/11/libstdcxx/disable-multilib-harder.patch b/pkgs/development/compilers/gcc-ng/11/libstdcxx/disable-multilib-harder.patch
new file mode 100644
index 000000000000..3cf72361b9f7
--- /dev/null
+++ b/pkgs/development/compilers/gcc-ng/11/libstdcxx/disable-multilib-harder.patch
@@ -0,0 +1,12 @@
+diff --git a/libstdc++-v3/configure.ac b/libstdc++-v3/configure.ac
+index 3c799be82b1..3e15198f2d9 100644
+--- a/libstdc++-v3/configure.ac
++++ b/libstdc++-v3/configure.ac
+@@ -634,7 +634,6 @@ _EOF
+    rm vpsed$$
+    echo 'MULTISUBDIR =' >> $ac_file
+    ml_norecursion=yes
+-   . ${multi_basedir}/config-ml.in
+    AS_UNSET([ml_norecursion])
+ ])
+ 
