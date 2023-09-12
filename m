From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] Build freebsd /bin; reorganize bootstrap tools to be more predictable
Date: Tue, 12 Sep 2023 18:29:27 +0000
Message-ID: <254801.patch.4aad97ae6e22@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/4aad97ae6e22ed5d5c730bd1c3cfc32c6417deb4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix             |   2 +-
 .../compilers/gcc/common/builder.nix          |  14 +--
 pkgs/development/tools/jq/default.nix         |   5 +
 pkgs/os-specific/bsd/freebsd/bin.nix          |  44 ++++++++
 pkgs/os-specific/bsd/freebsd/default.nix      |   7 +-
 pkgs/os-specific/bsd/freebsd/iconv.nix        |   2 +-
 pkgs/os-specific/bsd/freebsd/libc.nix         |   7 +-
 pkgs/os-specific/bsd/freebsd/libcasper.nix    |   7 +-
 pkgs/os-specific/bsd/freebsd/libdl.nix        |   5 +-
 pkgs/os-specific/bsd/freebsd/libedit.nix      |  11 ++
 pkgs/os-specific/bsd/freebsd/libelf.nix       |   5 +-
 pkgs/os-specific/bsd/freebsd/libjail.nix      |   8 ++
 pkgs/os-specific/bsd/freebsd/libkvm.nix       |   6 +-
 .../bsd/freebsd/libncurses-tinfo.nix          |   9 ++
 pkgs/os-specific/bsd/freebsd/libnv.nix        |   5 +-
 pkgs/os-specific/bsd/freebsd/libsm.nix        |  12 ++
 pkgs/os-specific/bsd/freebsd/libxo.nix        |   9 ++
 pkgs/os-specific/bsd/freebsd/setup-hook.sh    |   1 +
 pkgs/os-specific/bsd/freebsd/utils.nix        |  18 ---
 pkgs/stdenv/freebsd/default.nix               | 103 +++++++-----------
 pkgs/stdenv/freebsd/linkBS.sh                 |   4 +
 pkgs/tools/misc/expect/default.nix            |   5 +
 pkgs/top-level/unixtools.nix                  |  32 +-----
 23 files changed, 188 insertions(+), 133 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/bin.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libedit.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libjail.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libsm.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libxo.nix
 delete mode 100644 pkgs/os-specific/bsd/freebsd/utils.nix

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 4f54c6c99397..0020aae1f3a8 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration
   ++ lib.optional stdenv.isFreeBSD freebsd.libkvm;
 
-  propagatedBuildInputs = lib.optional stdenv.isDarwin ps;
+  propagatedBuildInputs = lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) ps;
 
   preConfigure = ''
     fixCmakeFiles .
diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 2b3c81944b2e..80cb1bebe1c8 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -217,23 +217,21 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
     # Move runtime libraries to lib output.
     moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.so*" "''${!outputLib}"
     moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.la"  "''${!outputLib}"
+    # libssp_nonshared.a is needed because it is referenced by libssp.la
+    moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.a"  "''${!outputLib}"
     moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dylib" "''${!outputLib}"
     moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dll.a" "''${!outputLib}"
     moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dll" "''${!outputLib}"
     moveToOutput "share/gcc-*/python" "''${!outputLib}"
 
-    # Runtime libraries should need no runtime dependencies on $out
-    OUT_HASH="$(echo $out | sed -n "s|^$NIX_STORE/\\([a-z0-9]\{32\}\\)-.*|\1|p")"
-    sed -i -e "s|$OUT_HASH|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" $(find ''${!outputLib} -type f)
-
-    if [ -z "$enableShared" ]; then
-        moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.a" "''${!outputLib}"
-    fi
-
     for i in "''${!outputLib}/''${targetConfig}"/lib/*.{la,py}; do
         substituteInPlace "$i" --replace "$out" "''${!outputLib}"
     done
 
+    # Runtime libraries should need no runtime dependencies on $out
+    OUT_HASH="$(echo $out | sed -n "s|^$NIX_STORE/\\([a-z0-9]\{32\}\\)-.*|\1|p")"
+    sed -i -e "s|$OUT_HASH|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" $(find ''${!outputLib} -type f)
+
     if [ -n "$enableMultilib" ]; then
         moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.so*" "''${!outputLib}"
         moveToOutput "''${targetConfig+$targetConfig/}lib64/lib*.la"  "''${!outputLib}"
diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index 7804533654ba..7ab170c5daa0 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -6,6 +6,7 @@
 , bison
 , onigurumaSupport ? true
 , oniguruma
+, patchelf
 }:
 
 stdenv.mkDerivation rec {
@@ -56,6 +57,10 @@ stdenv.mkDerivation rec {
   # jq is linked to libjq:
   ++ lib.optional (!stdenv.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
 
+  preFixup = ''
+    patchelf --shrink-rpath --allowed-rpath-prefixes /nix/store "$bin/bin/jq"
+  '';
+
   # Break the dependency cycle: $dev refers to $bin via propagated-build-outputs, and
   # $bin refers to $dev because of https://github.com/jqlang/jq/commit/583e4a27188a2db097dd043dd203b9c106bba100
   postFixup = ''
diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
new file mode 100644
index 000000000000..f825d6c216fd
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -0,0 +1,44 @@
+{ mkDerivation, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, ...}:
+mkDerivation {
+  pname = "utils";
+  path = "bin";
+  extraPaths = [/*"sbin" "usr.bin" "usr.sbin"*/ "sys/conf" "sys/sys/param.h" "contrib/sendmail" "contrib/tcsh" "usr.bin/printf" "lib/libsm"];
+  buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal  # TODO bmake??
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+
+    buildPackages.yacc
+    buildFreebsd.gencat
+  ];
+
+  MK_TESTS = "no";
+
+  postPatch = ''
+    sed -E -i -e '/#define\tBSD.*/d' $BSDSRCDIR/sys/sys/param.h
+    sed -E -i -e '/^SYMLINKS.*/d' $BSDSRCDIR/bin/*/Makefile
+    sed -E -i -e 's/mktemp -t ka/mktemp -t kaXXXXXX/' $BSDSRCDIR/bin/sh/mkbuiltins $BSDSRCDIR/bin/sh/mktokens
+  '';
+
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    make -C $BSDSRCDIR/lib/libsm $makeFlags
+  '';
+
+  preInstall = ''
+    makeFlags="$makeFlags -j1"
+  '';
+
+  #postBuild = ''
+  #  make -C $BSDSRCDIR/sbin $makeFlags
+  #  make -C $BSDSRCDIR/usr.bin $makeFlags
+  #  make -C $BSDSRCDIR/usr.sbin $makeFlags
+  #'';
+
+  #postInstall = ''
+  #  make -C $BSDSRCDIR/sbin $makeFlags install
+  #  make -C $BSDSRCDIR/usr.bin $makeFlags install
+  #  make -C $BSDSRCDIR/usr.sbin $makeFlags install
+  #'';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 96c6bdea73bf..38ee267cf691 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -57,7 +57,7 @@ lib.makeScope newScope (self: with self; {
   rpcgen = callPackage ./rpcgen.nix {};
   gencat = callPackage ./gencat.nix {};
   cp = callPackage ./cp.nix {};
-  utils = callPackage ./utils.nix {};
+  bin = callPackage ./bin.nix {};
   libkvm = callPackage ./libkvm.nix {};
   libdl = callPackage ./libdl.nix {};
   libelf = callPackage ./libelf.nix {};
@@ -66,4 +66,9 @@ lib.makeScope newScope (self: with self; {
   libcasper = callPackage ./libcasper.nix {};
   libnv = callPackage ./libnv.nix {};
   libutil = callPackage ./libutil.nix {};
+  libjail = callPackage ./libjail.nix {};
+  libxo = callPackage ./libxo.nix {};
+  libncurses-tinfo = callPackage ./libncurses-tinfo.nix {};
+  libedit = callPackage ./libedit.nix {};
+  libsm = callPackage ./libsm.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/iconv.nix b/pkgs/os-specific/bsd/freebsd/iconv.nix
index 0ee4c952eb89..11e9e0d7c7d8 100644
--- a/pkgs/os-specific/bsd/freebsd/iconv.nix
+++ b/pkgs/os-specific/bsd/freebsd/iconv.nix
@@ -1,5 +1,5 @@
 { mkDerivation, libc, libcapsicum, libcasper, ...}:
 mkDerivation {
   path = "usr.bin/iconv";
-  buildInputs = [libc libcapsicum libcasper];
+  buildInputs = [libcapsicum libcasper];
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index cbaf780003e4..793166c92874 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -120,8 +120,9 @@ mkDerivation rec {
     find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
     popd
 
-    $CC -nodefaultlibs -lgcc -shared -o $out/lib/libgcc_s.so
-    $AR r $out/lib/libgcc_eh.a  # experimental
+    mkdir -p $libgcc/lib
+    $CC -nodefaultlibs -lgcc -shared -o $libgcc/lib/libgcc_s.so
+    $AR r $libgcc/lib/libgcc_eh.a
 
     NIX_CFLAGS_COMPILE+=" -B$out/lib"
     NIX_CFLAGS_COMPILE+=" -I$out/include"
@@ -162,4 +163,6 @@ mkDerivation rec {
 
   # definitely a bad idea to enable stack protection on the stack protection initializers
   hardeningDisable = [ "stackprotector" ];
+
+  outputs = ["out" "libgcc"];
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libcasper.nix b/pkgs/os-specific/bsd/freebsd/libcasper.nix
index 79dd1d607bc2..4c6a79a42b37 100644
--- a/pkgs/os-specific/bsd/freebsd/libcasper.nix
+++ b/pkgs/os-specific/bsd/freebsd/libcasper.nix
@@ -1,7 +1,10 @@
 { lib, stdenv, mkDerivation, libc, libnv, ...}:
 mkDerivation {
-  path = "lib/libcasper/libcasper";
-  buildInputs = [libc libnv];
+  path = "lib/libcasper";
+  extraPaths = ["lib/Makefile.inc"];
+  buildInputs = [libnv];
+
+  MK_TESTS = "no";
 
   makeFlags = [
     "STRIP=-s" # flag to install, not command
diff --git a/pkgs/os-specific/bsd/freebsd/libdl.nix b/pkgs/os-specific/bsd/freebsd/libdl.nix
index 10087b26b91b..571a8e0f4f69 100644
--- a/pkgs/os-specific/bsd/freebsd/libdl.nix
+++ b/pkgs/os-specific/bsd/freebsd/libdl.nix
@@ -2,5 +2,8 @@
 mkDerivation {
   path = "lib/libdl";
   extraPaths = ["lib/libc" "libexec/rtld-elf"];
-  buildInputs = [libc];
+  buildInputs = [];
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T"
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libedit.nix b/pkgs/os-specific/bsd/freebsd/libedit.nix
new file mode 100644
index 000000000000..77e57fa61908
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libedit.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, libncurses-tinfo, ...}:
+mkDerivation {
+  path = "lib/libedit";
+  extraPaths = ["contrib/libedit"];
+  buildInputs = [libncurses-tinfo];
+  MK_TESTS = "no";
+
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libelf.nix b/pkgs/os-specific/bsd/freebsd/libelf.nix
index 987db4af0eb5..e7c8f4d7b9fe 100644
--- a/pkgs/os-specific/bsd/freebsd/libelf.nix
+++ b/pkgs/os-specific/bsd/freebsd/libelf.nix
@@ -2,10 +2,13 @@
 mkDerivation {
   path = "lib/libelf";
   extraPaths = ["lib/libc" "contrib/elftoolchain" "sys/sys/elf32.h" "sys/sys/elf64.h" "sys/sys/elf_common.h"];
-  buildInputs = [libc];
+  buildInputs = [];
   nativeBuildInputs = [
     bsdSetupHook freebsdSetupHook
     buildFreebsd.bmakeMinimal  # TODO bmake??
     buildFreebsd.install buildPackages.m4
   ];
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libjail.nix b/pkgs/os-specific/bsd/freebsd/libjail.nix
new file mode 100644
index 000000000000..e0f076966fa8
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libjail.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libjail";
+  MK_TESTS = "no";
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libkvm.nix b/pkgs/os-specific/bsd/freebsd/libkvm.nix
index ab9a00499acd..09a9f9ee1aed 100644
--- a/pkgs/os-specific/bsd/freebsd/libkvm.nix
+++ b/pkgs/os-specific/bsd/freebsd/libkvm.nix
@@ -2,6 +2,10 @@
 mkDerivation {
   path = "lib/libkvm";
   extraPaths = ["sys"];
-  buildInputs = [libc libelf];
+  buildInputs = [libelf];
   MK_TESTS = "no";
+
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
new file mode 100644
index 000000000000..9abfefa55c2a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/ncurses/tinfo";
+  extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
+  MK_TESTS = "no";
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libnv.nix b/pkgs/os-specific/bsd/freebsd/libnv.nix
index b05ef3a0cc91..d72caf260741 100644
--- a/pkgs/os-specific/bsd/freebsd/libnv.nix
+++ b/pkgs/os-specific/bsd/freebsd/libnv.nix
@@ -2,6 +2,9 @@
 mkDerivation {
   path = "lib/libnv";
   extraPaths = ["sys/contrib/libnv" "sys/sys"];
-  buildInputs = [libc];
+  buildInputs = [];
   MK_TESTS = "no";
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libsm.nix b/pkgs/os-specific/bsd/freebsd/libsm.nix
new file mode 100644
index 000000000000..0cce0eb0b348
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libsm.nix
@@ -0,0 +1,12 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libsm";
+  extraPaths = ["contrib/sendmail"];
+  postPatch = ''
+    sed -E -i -e '/^INTERNALLIB.*/d' $BSDSRCDIR/lib/libsm/Makefile
+  '';
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '';
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libxo.nix b/pkgs/os-specific/bsd/freebsd/libxo.nix
new file mode 100644
index 000000000000..633d88d441ee
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libxo.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libxo";
+  extraPaths = ["contrib/libxo"];
+  MK_TESTS = "no";
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/setup-hook.sh b/pkgs/os-specific/bsd/freebsd/setup-hook.sh
index 929782954ba7..ea189faf580e 100644
--- a/pkgs/os-specific/bsd/freebsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/freebsd/setup-hook.sh
@@ -5,6 +5,7 @@ setFreeBSDSrcTop() {
 addFreeBSDMakeFlags() {
   makeFlags="SBINDIR=${!outputBin}/bin $makeFlags"
   makeFlags="LIBEXECDIR=${!outputLib}/libexec $makeFlags"
+  makeFlags="LIBDATADIR=${!outputLib}/data $makeFlags"
   makeFlags="INCLUDEDIR=${!outputDev}/include $makeFlags"
 }
 
diff --git a/pkgs/os-specific/bsd/freebsd/utils.nix b/pkgs/os-specific/bsd/freebsd/utils.nix
deleted file mode 100644
index fa619e5927e8..000000000000
--- a/pkgs/os-specific/bsd/freebsd/utils.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ mkDerivation, ...}:
-mkDerivation {
-  pname = "utils";
-  path = "bin";
-  extraPaths = ["sbin" "usr.bin" "usr.sbin"];
-
-  postBuild = ''
-    make -C $BSDSRCDIR/sbin $makeFlags
-    make -C $BSDSRCDIR/usr.bin $makeFlags
-    make -C $BSDSRCDIR/usr.sbin $makeFlags
-  '';
-
-  postInstall = ''
-    make -C $BSDSRCDIR/sbin $makeFlags install
-    make -C $BSDSRCDIR/usr.bin $makeFlags install
-    make -C $BSDSRCDIR/usr.sbin $makeFlags install
-  '';
-}
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 53090e47b6c4..4fd377d0e359 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -48,9 +48,9 @@ in
       inherit (all-bootstrap-files) tar unxz mkdir chmod bootstrapFiles;
     });
 
-    linkBS = (attrs: derivation (attrs // rec {
+    linkBS = (attrs: derivation (attrs // {
       inherit system;
-      name = builtins.baseNameOf (builtins.elemAt attrs.paths 0);
+      name = attrs.name or (builtins.baseNameOf (builtins.elemAt attrs.paths 0));
       src = bootstrap-tools;
       builder = all-bootstrap-files.bash;
       args = [./linkBS.sh];
@@ -58,18 +58,20 @@ in
       PATH = "${bootstrap-tools}/bin";
     }));
 
+    bootstrapLibs = linkBS { name = "bootstrapLibs"; paths = ["lib" "include" "share" "libexec"]; pname = "libs"; version = "bootstrap"; };
+    bsdcp = linkBS { paths = [ "bin/bsdcp" ]; };
     patchelf = linkBS { paths = [ "bin/patchelf" ]; };
-    bash = linkBS { paths = ["bin/bash"]; shell = "bin/bash"; };
+    bash = linkBS { paths = ["bin/bash" "bin/sh"]; shell = "bin/bash"; };
     curl = linkBS { paths = ["bin/curl" "bin/curl-config" ]; };
-    clang = linkBS { paths = [ "bin/clang" "bin/clang++" ]; version = "16"; };
-    coreutils = linkBS { paths = map (str: "bin/" + str) [
-      "arch" "base64" "basename" "cat" "chcon"
+    clang = linkBS { paths = [ "bin/clang" "bin/clang++" "bin/cpp" ]; version = "16"; };
+    coreutils = linkBS { name = "coreutils"; paths = map (str: "bin/" + str) [
+      "base64" "basename" "cat" "chcon"
       "chgrp" "chmod" "chown" "chroot" "cksum"
       "comm" "cp" "csplit" "cut" "date"
       "dd" "df" "dir" "dircolors" "dirname"
       "du" "echo" "env" "expand" "expr"
       "factor" "false" "fmt" "fold" "groups"
-      "head" "hostid" "hostname" "id" "install"
+      "head" "hostid" "id" "install"
       "join" "kill" "link" "ln" "logname"
       "ls" "md5sum" "mkdir" "mkfifo" "mknod"
       "mktemp" "mv" "nice" "nl" "nohup"
@@ -81,31 +83,29 @@ in
       "sum" "tac" "tail" "tee" "test"
       "timeout" "touch" "tr" "true" "truncate"
       "tsort" "tty" "uname" "unexpand" "uniq"
-      "unlink" "uptime" "users" "vdir" "wc"
+      "unlink" "users" "vdir" "wc"
       "who" "whoami" "yes"
     ]; };
-    diffutils = linkBS { paths = map (str: "bin/" + str) [
+    diffutils = linkBS { name = "diffutils"; paths = map (str: "bin/" + str) [
       "diff" "cmp" "diff3" "sdiff"
     ]; };
-    findutils = linkBS { paths = map (str: "bin/" + str) [
-      "find" "locate" "updatedb" "xargs"
-    ]; };
+    findutils = linkBS { name = "findutils"; paths = [ "bin/find" "bin/xargs" ]; };
     iconv = linkBS { paths = [ "bin/iconv" ]; };
     patch = linkBS { paths = [ "bin/patch" ]; };
     gnutar = linkBS { paths = [ "bin/tar" ]; };
     gawk = linkBS { paths = [ "bin/awk" "bin/gawk" ]; };
     gnumake = linkBS { paths = [ "bin/make" ]; };
-    gnugrep = linkBS { paths = [ "bin/grep" "bin/egrep" "bin/fgrep" "bin/rgrep" ]; };
+    gnugrep = linkBS { paths = [ "bin/grep" "bin/egrep" "bin/fgrep" ]; };
     gnused = linkBS { paths = [ "bin/sed" ]; };
     gzip = linkBS { paths = [ "bin/gzip" "bin/gunzip" ]; };
     bzip2 = linkBS { paths = [ "bin/bzip2" ]; };
     xz = linkBS { paths = [ "bin/xz" "bin/unxz" ]; };
     cacert = linkBS { paths = [ "etc/ssl/certs" "nix-support/setup-hook" ]; };
-    binutils = linkBS { paths = map (str: "bin/" + str) [
-      "ld" "as" "gold" "addr2line" "ar" "c++filt"
-      "dlltool" "elfedit" "gprof" "gprofng" "nlmconv"
-      "nm" "objcopy" "ranlinb" "readelf" "size"
-      "strings" "strip" "windmc" "windres"
+    binutils = linkBS { name = "binutils"; paths = map (str: "bin/" + str) [
+      "ld" "as" "addr2line" "ar" "c++filt"
+      "elfedit" "gprof" "objdump"
+      "nm" "objcopy" "ranlib" "readelf" "size"
+      "strings" "strip"
     ]; };
 
 
@@ -116,11 +116,11 @@ in
 
     stdenvNoCC = import ../generic {
       inherit config;
-      name = "stdenvNoCC-freebsd-boot-0";
+      name = "freebsd-boot-0-stdenvNoCC";
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
-      initialPath = [ bootstrap-tools ];
+      initialPath = [coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash xz gzip bzip2 bsdcp];
       shell = "${bash}/bin/bash";
       fetchurlBoot = fetchurl;
       cc = null;
@@ -128,36 +128,35 @@ in
 
     stdenv = import ../generic {
       inherit config;
-      name = "stdenv-freebsd-boot-0";
+      name = "freebsd-boot-0-stdenv";
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
-      initialPath = [coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash xz gzip bzip2];
+      initialPath = [coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash xz gzip bzip2 bsdcp];
       shell = "${bash}/bin/bash";
       fetchurlBoot = fetchurl;
       extraNativeBuildInputs = [./unpack-source.sh];
       cc = import ../../build-support/cc-wrapper ({
         inherit lib;
-        name = "bootstrap-tools-cc-wrapper";
+        name = "freebsd-boot-0-cc";
         nixSupport = {
-          libcxx-ldflags = ["-stdlib=libc++" "-unwind=libunwind" "-lunwind"];
-          libcxx-cxxflags = ["-isystem ${bootstrap-tools}/include/c++/v1"];
+          libcxx-ldflags = ["-lunwind"];
+          libcxx-cxxflags = ["-isystem ${bootstrapLibs}/include/c++/v1"];
         };
         stdenvNoCC = stdenvNoCC;
-        libc = bootstrap-tools;
+        libc = bootstrapLibs;
         propagateDoc = false;
         nativeTools = false;
         nativeLibc = false;
         gnugrep = gnugrep;
         coreutils = coreutils;
         cc = clang;
-        #libcxx = bootstrap-tools;
         isClang = true;
         bintools = import ../../build-support/bintools-wrapper {
           inherit lib;
           stdenvNoCC = stdenvNoCC;
-          name = "bootstrap-tools-bintools-wrapper";
-          libc = bootstrap-tools;
+          name = "freebsd-boot-0-bintools";
+          libc = bootstrapLibs;
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
@@ -167,14 +166,7 @@ in
         };
       });
       overrides = self: super: {
-        inherit bootstrap-tools fetchurl;
-        #freebsd = super.freebsd.overrideScope (self': super': {
-        #  boot-install = bootstrap-tools;
-        #  install = bootstrap-tools;
-        #});
-        curl = curl;
-        cacert = cacert;
-        iconv = iconv;
+        inherit fetchurl curl cacert iconv;
         curlReal = super.curl;
       };
       preHook = ''
@@ -184,33 +176,6 @@ in
     };
   in { inherit config overlays stdenv; })
 
-  #(prevStage: rec {
-  #  inherit config overlays;
-  #  stdenv = import ../generic {
-  #    inherit config;
-  #    name = "stdenv-freebsd-boot-1";
-  #    buildPlatform = localSystem;
-  #    hostPlatform = localSystem;
-  #    targetPlatform = localSystem;
-  #    initialPath = [ prevStage.coreutils prevStage.findutils prevStage.bootstrap-tools];
-  #    shell = "${prevStage.bootstrap-tools}/bin/bash";
-  #    fetchurlBoot = prevStage.fetchurl;
-  #    extraNativeBuildInputs = [./unpack-source.sh];
-  #    cc = prevStage.stdenv.cc;
-  #    overrides = self: super: {
-  #      fetchurl = prevStage.fetchurl;
-  #      freebsd = super.freebsd.overrideScope (self': super': {
-  #        boot-install = prevStage.coreutils;
-  #      });
-  #      curl = prevStage.bootstrap-tools;
-  #    };
-  #    preHook = ''
-  #        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
-  #        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
-  #      '';
-  #  };
-  #})
-
   (prevStage: let
     fetchurlBoot = import ../../build-support/fetchurl {
       inherit lib stdenvNoCC;
@@ -243,7 +208,10 @@ in
       shell = "${prevStage.bash}/bin/bash";
       cc = import ../../build-support/cc-wrapper ({
         inherit lib stdenvNoCC;
-        name = "stdenv-freebsd-boot-1-cc";
+        name = "freebsd-boot-1-cc";
+        nixSupport = {
+          cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "--push-state" "--as-needed" "-lgcc_s" "--pop-state"];
+        };
         inherit (prevStage.freebsd) libc;
         inherit (prevStage) gnugrep coreutils;
         propagateDoc = false;
@@ -253,7 +221,7 @@ in
         isGNU = true;
         bintools = import ../../build-support/bintools-wrapper {
           inherit lib stdenvNoCC;
-          name = "bootstrap-tools-bintools-wrapper";
+          name = "freebsd-boot-1-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
           bintools = prevStage.bintools-unwrapped;
@@ -266,6 +234,9 @@ in
         curl = prevStage.curlReal;
         bash = prevStage.bash;
         gitMinimal = prevStage.gitMinimal;
+        freebsd = super.freebsd.overrideScope (self: super: {
+          libdl = prevStage.freebsd.libdl;
+        });
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
diff --git a/pkgs/stdenv/freebsd/linkBS.sh b/pkgs/stdenv/freebsd/linkBS.sh
index 7f17630ee23a..19b491d2c3c4 100644
--- a/pkgs/stdenv/freebsd/linkBS.sh
+++ b/pkgs/stdenv/freebsd/linkBS.sh
@@ -1,6 +1,10 @@
 #!/usr/bin/env bash
 
 for path in $paths; do
+    if ! [ -e "$src/$path" ]; then
+        echo "Error: $path does not exist"
+        exit 1
+    fi
     mkdir -p $out/$(dirname $path)
     ln -s $src/$path $out/$path
 done
diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
index c696d1cf53a8..d9c69efae840 100644
--- a/pkgs/tools/misc/expect/default.nix
+++ b/pkgs/tools/misc/expect/default.nix
@@ -38,6 +38,11 @@ tcl.mkTclDerivation rec {
     sed -i "s,/bin/stty,$(type -p stty),g" configure.in
   '';
 
+  # software doesn't work on clang16 yet...
+  preConfigure = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-implicit-int -Wno-implicit-function-declaration"
+  '';
+
   nativeBuildInputs = [ autoreconfHook makeWrapper ];
 
   strictDeps = true;
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index ed22544bfa00..846e9d9f077e 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -54,17 +54,14 @@ let
     arp = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     col = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.text_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     column = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.text_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     eject = {
       linux = pkgs.util-linux;
@@ -73,121 +70,99 @@ let
       linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc
               else pkgs.netbsd.getconf;
       darwin = pkgs.darwin.system_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     getent = {
       linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc.getent
               else pkgs.netbsd.getent;
       darwin = pkgs.netbsd.getent;
-      freebsd = pkgs.freebsd.utils;
     };
     getopt = {
       linux = pkgs.util-linux;
       darwin = pkgs.getopt;
-      freebsd = pkgs.freebsd.utils;
     };
     fdisk = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     fsck = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     hexdump = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.shell_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     hostname = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.shell_cmds;
-      freebsd = pkgs.freebsd.utils;
+      freebsd = pkgs.freebsd.bin;
     };
     ifconfig = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     killall = {
       linux = pkgs.psmisc;
       darwin = pkgs.darwin.shell_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     locale = {
       linux = pkgs.glibc;
       darwin = pkgs.darwin.adv_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     logger = {
       linux = pkgs.util-linux;
-      freebsd = pkgs.freebsd.utils;
     };
     more = {
       linux = pkgs.util-linux;
       darwin = more_compat;
-      freebsd = pkgs.freebsd.utils;
     };
     mount = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     netstat = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     ping = {
       linux = pkgs.iputils;
       darwin = pkgs.darwin.network_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     ps = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.ps;
-      freebsd = pkgs.freebsd.utils;
+      freebsd = pkgs.freebsd.bin;
     };
     quota = {
       linux = pkgs.linuxquota;
       darwin = pkgs.darwin.diskdev_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     route = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     script = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.shell_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     sysctl = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.system_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     top = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.top;
-      freebsd = pkgs.freebsd.utils;
     };
     umount = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     whereis = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.shell_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     wall = {
       linux = pkgs.util-linux;
-      freebsd = pkgs.freebsd.utils;
     };
     watch = {
       linux = pkgs.procps;
@@ -195,17 +170,14 @@ let
       # watch is the only command from procps that builds currently on
       # Darwin. Unfortunately no other implementations exist currently!
       darwin = pkgs.callPackage ../os-specific/linux/procps-ng {};
-      freebsd = pkgs.freebsd.utils;
     };
     write = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.basic_cmds;
-      freebsd = pkgs.freebsd.utils;
     };
     xxd = {
       linux = pkgs.vim;
       darwin = pkgs.vim;
-      freebsd = pkgs.freebsd.utils;
     };
   };
 
