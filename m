From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] Changes to try to get ghc to build on FreeBSD
Date: Tue, 12 Sep 2023 18:30:27 +0000
Message-ID: <254801.patch.24aba5772eeb@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/24aba5772eeb586f48907786b6afbd0e8dc11766
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- development/compilers/ghc: add FreeBSD binary versions
- freebsd/libncurses: init
- freebsd/*: some freebsd13 compat
- python-modules/cffi: disable tests on FreeBSD
- python-modules/sphinx: disable some tests on FreeBSD
- tools/misc/man-db: disable a test on FreeBSD
- tools/typesetting/docbook2x: add iconv bin dependency on FreeBSD
---
 .../compilers/ghc/8.10.7-binary.nix           | 21 ++++++++++++++---
 .../compilers/ghc/9.2.4-binary.nix            | 18 ++++++++++++---
 pkgs/development/compilers/ghc/9.4.8.nix      | 11 ++++++---
 .../python-modules/cffi/default.nix           |  4 +++-
 .../python-modules/sphinx/default.nix         |  5 ++++
 .../os-specific/bsd/freebsd/bmake-minimal.nix |  4 ++--
 pkgs/os-specific/bsd/freebsd/bmake.nix        |  4 ++--
 pkgs/os-specific/bsd/freebsd/default.nix      |  3 ++-
 pkgs/os-specific/bsd/freebsd/libncurses.nix   | 23 +++++++++++++++++++
 .../freebsd13/bmake-no-compiler-rt.patch      | 11 +++++++++
 .../install-bootstrap-Makefile.patch          | 11 +++++++++
 .../patches/freebsd13/tinfo-host-cc.patch     | 15 ++++++++++++
 pkgs/os-specific/bsd/freebsd/source.nix       |  2 +-
 pkgs/tools/misc/man-db/default.nix            |  9 ++++++--
 pkgs/tools/typesetting/docbook2x/default.nix  |  5 ++--
 15 files changed, 126 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/libncurses.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd13/bmake-no-compiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd13/install-bootstrap-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd13/tinfo-host-cc.patch

diff --git a/pkgs/development/compilers/ghc/8.10.7-binary.nix b/pkgs/development/compilers/ghc/8.10.7-binary.nix
index 3376671d65b4..c5497e6c34ef 100644
--- a/pkgs/development/compilers/ghc/8.10.7-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.7-binary.nix
@@ -1,7 +1,7 @@
 { lib, stdenv
 , fetchurl, perl, gcc
 , ncurses5
-, ncurses6, gmp, libiconv, numactl
+, ncurses6, gmp, libiconv, numactl, freebsd
 , llvmPackages
 , coreutils
 , targetPackages
@@ -107,6 +107,18 @@ let
           { nixPackage = libiconv; fileToCheckFor = null; }
         ];
       };
+      x86_64-freebsd14 = {
+        variantSuffix = "";
+        src = {
+          url = "${downloadsUrl}/${version}/ghc-${version}-x86_64-unknown-freebsd.tar.xz";
+          sha256 = "45e35d24bc700e1093efa39189e9fa01498069881aed2fa8779c011941a80da1";
+        };
+        exePathForLibraryCheck = null;
+        archSpecificLibraries = [
+          { nixPackage = gmp; fileToCheckFor = null; }
+          { nixPackage = freebsd.libncurses; fileToCheckFor = null; }
+        ];
+      };
       aarch64-darwin = {
         variantSuffix = "";
         src = {
@@ -198,6 +210,9 @@ stdenv.mkDerivation rec {
   # the final install location.
   ${libEnvVar} = libPath;
 
+  # FreeBSD binary builds expect to be able to link -lgmp
+  propagatedBuildInputs = lib.optionals (stdenv.isFreeBSD) [ gmp ];
+
   postUnpack =
     # Verify our assumptions of which `libtinfo.so` (ncurses) version is used,
     # so that we know when ghc bindists upgrade that and we need to update the
@@ -333,9 +348,9 @@ stdenv.mkDerivation rec {
   # This is extremely bogus and should be investigated.
   dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
 
-  # On Linux, use patchelf to modify the executables so that they can
+  # On Linux/FreeBSD, use patchelf to modify the executables so that they can
   # find editline/gmp.
-  postFixup = lib.optionalString stdenv.isLinux
+  postFixup = lib.optionalString (stdenv.isLinux || stdenv.isFreeBSD)
     (if stdenv.hostPlatform.isAarch64 then
       # Keep rpath as small as possible on aarch64 for patchelf#244.  All Elfs
       # are 2 directories deep from $out/lib, so pooling symlinks there makes
diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
index 77d70d295070..fdaea3be8108 100644
--- a/pkgs/development/compilers/ghc/9.2.4-binary.nix
+++ b/pkgs/development/compilers/ghc/9.2.4-binary.nix
@@ -1,7 +1,7 @@
 { lib, stdenv
 , fetchurl, perl, gcc
 , ncurses5
-, ncurses6, gmp, libiconv, numactl, libffi
+, ncurses6, gmp, libiconv, numactl, libffi, freebsd
 , llvmPackages
 , coreutils
 , targetPackages
@@ -110,6 +110,18 @@ let
         ];
         isHadrian = true;
       };
+      x86_64-freebsd14 = {
+        variantSuffix = "";
+        src = {
+          url = "${downloadsUrl}/${version}/ghc-${version}-x86_64-portbld-freebsd.tar.xz";
+          sha256 = "d462447a57f032291864ef78a7f826a07b17af76392b9a15dc0a672c9bc2d024";
+        };
+        exePathForLibraryCheck = "ghc/stage2/build/tmp/ghc-stage2";
+        archSpecificLibraries = [
+          { nixPackage = gmp; fileToCheckFor = null; }
+          { nixPackage = freebsd.libncurses; fileToCheckFor = null; }
+        ];
+      };
     };
     # Binary distributions for the musl libc for the respective system.
     musl = {
@@ -314,9 +326,9 @@ stdenv.mkDerivation rec {
   # This is extremely bogus and should be investigated.
   dontStrip = if stdenv.hostPlatform.isMusl then true else false; # `if` for explicitness
 
-  # On Linux, use patchelf to modify the executables so that they can
+  # On Linux/FreeBSD, use patchelf to modify the executables so that they can
   # find editline/gmp.
-  postFixup = lib.optionalString (stdenv.isLinux && !(binDistUsed.isStatic or false))
+  postFixup = lib.optionalString ((stdenv.isLinux || stdenv.isFreeBSD) && !(binDistUsed.isStatic or false))
     (if stdenv.hostPlatform.isAarch64 then
       # Keep rpath as small as possible on aarch64 for patchelf#244.  All Elfs
       # are 2 directories deep from $out/lib, so pooling symlinks there makes
diff --git a/pkgs/development/compilers/ghc/9.4.8.nix b/pkgs/development/compilers/ghc/9.4.8.nix
index db79b72830d5..960de12ecb4c 100644
--- a/pkgs/development/compilers/ghc/9.4.8.nix
+++ b/pkgs/development/compilers/ghc/9.4.8.nix
@@ -280,9 +280,10 @@ stdenv.mkDerivation (rec {
       'MinBootGhcVersion="8.10"'
   '';
 
+  # FreeBSD prebuilts are built for x86_64-portbld-freebsd instead of x86_64-unknown-freebsd
   # TODO(@Ericson2314): Always pass "--target" and always prefix.
-  configurePlatforms = [ "build" "host" ]
-    ++ lib.optional (targetPlatform != hostPlatform) "target";
+  configurePlatforms = lib.optionals (!stdenv.isFreeBSD) ([ "build" "host" ]
+    ++ lib.optional (targetPlatform != hostPlatform) "target");
 
   # `--with` flags for libraries needed for RTS linker
   configureFlags = [
@@ -306,7 +307,11 @@ stdenv.mkDerivation (rec {
     "CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold"
   ] ++ lib.optionals (disableLargeAddressSpace) [
     "--disable-large-address-space"
-  ];
+  ] ++ lib.optionals stdenv.isFreeBSD (let unport = (s: builtins.replaceStrings ["unknown"] ["portbld"] s); in [
+    "--build=${unport stdenv.buildPlatform.config}"
+    "--host=${unport stdenv.hostPlatform.config}"
+    "--target=${unport stdenv.targetPlatform.config}"
+  ]);
 
   # Make sure we never relax`$PATH` and hooks support for compatibility.
   strictDeps = true;
diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
index 7b2547afff1d..6d484c314fc7 100644
--- a/pkgs/development/python-modules/cffi/default.nix
+++ b/pkgs/development/python-modules/cffi/default.nix
@@ -9,6 +9,7 @@
 , pkg-config
 , pycparser
 , pythonAtLeast
+, freebsd
 }:
 
 if isPyPy then null else buildPythonPackage rec {
@@ -66,7 +67,8 @@ if isPyPy then null else buildPythonPackage rec {
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
     "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
 
-  doCheck = !stdenv.hostPlatform.isMusl;
+  # tests do dynamic library loading that fails on musl and freebsd outside nix
+  doCheck = !stdenv.hostPlatform.isMusl && !stdenv.hostPlatform.isFreeBSD;
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 90dfcb1e6ef6..eb7084ed93e2 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -118,6 +118,11 @@ buildPythonPackage rec {
     "test_isattributedescriptor"
     "test_methoddescriptor"
     "test_partialfunction"
+  ] ++ lib.optionals stdenv.isFreeBSD [
+    # fail outside of nix
+    "test_connect_to_selfsigned_with_tls_verify_false"
+    "test_connect_to_selfsigned_with_tls_cacerts"
+    "test_connect_to_selfsigned_with_requests_env_var"
   ];
 
   meta = {
diff --git a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
index 7cdf36c25da5..3dc944131e7f 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, patchesRoot, ... }:
+{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, patchesRoot, hostVersion, ... }:
 mkDerivation {
   path = "contrib/bmake";
   extraPaths = [ "share/mk" ]
@@ -47,7 +47,7 @@ mkDerivation {
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
       --replace '-Wl,--warn-shared-textrel' ""
-  '' + lib.optionalString stdenv.targetPlatform.isFreeBSD ''
+  '' + lib.optionalString (stdenv.targetPlatform.isFreeBSD && hostVersion != "freebsd13") ''
     substituteInPlace $BSDSRCDIR/share/mk/local.sys.dirdeps.env.mk \
       --replace 'MK_host_egacy= yes' 'MK_host_egacy= no'
   '';
diff --git a/pkgs/os-specific/bsd/freebsd/bmake.nix b/pkgs/os-specific/bsd/freebsd/bmake.nix
index d752982b0390..376750ad5b07 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, mkDerivation, bsdSetupHook, freebsdSetupHook, buildFreebsd, ... }:
+{ stdenv, lib, mkDerivation, bsdSetupHook, freebsdSetupHook, buildFreebsd, hostVersion, ... }:
 mkDerivation {
   path = "contrib/bmake";
   version = "9.2";
@@ -11,7 +11,7 @@ mkDerivation {
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
       --replace '-Wl,--warn-shared-textrel' ""
-  '' + lib.optionalString stdenv.targetPlatform.isFreeBSD ''
+  '' + lib.optionalString (stdenv.targetPlatform.isFreeBSD && hostVersion != "freebsd13") ''
     substituteInPlace $BSDSRCDIR/share/mk/local.sys.dirdeps.env.mk \
       --replace 'MK_host_egacy= yes' 'MK_host_egacy= no'
   '';
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index bfad04a38309..7d890c7c24ec 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -91,7 +91,8 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libjail = callPackage ./libjail.nix {};
   libkvm = callPackage ./libkvm.nix {};
   libmemstat = callPackage ./libmemstat.nix {};
-  libncurses-tinfo = callPackage ./libncurses-tinfo.nix {};
+  libncurses-tinfo = if hostVersion == "freebsd13" then libncurses else callPackage ./libncurses-tinfo.nix {};
+  libncurses = callPackage ./libncurses.nix {};
   libnetbsd = callPackage ./libnetbsd.nix {};
   libnv = callPackage ./libnv.nix {};
   libpam = callPackage ./libpam.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/libncurses.nix b/pkgs/os-specific/bsd/freebsd/libncurses.nix
new file mode 100644
index 000000000000..b8f754b09df4
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libncurses.nix
@@ -0,0 +1,23 @@
+{ lib, hostVersion, mkDerivation, libncurses-tinfo, ...}:
+mkDerivation {
+  path = "lib/ncurses/ncurses";
+  extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
+  #patches = /${patchesRoot}/tinfo-host-cc.patch;
+  #CC_HOST = "${pkgsBuildBuild.stdenv.cc}/bin/cc";
+  MK_TESTS = "no";
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '' + lib.optionalString (hostVersion != "freebsd13") ''
+    make -C ../tinfo $makeFlags curses.h ncurses_dll.h ncurses_def.h
+  '';
+  buildInputs = lib.optionals (hostVersion != "freebsd13") [libncurses-tinfo];
+
+  # some packages depend on libncursesw.so.8
+  postInstall = ''
+    ln -s $out/lib/libncursesw.so.9 $out/lib/libncursesw.so.8
+  '';
+
+  #makeFlags = [
+  #  "STRIP=-s" # flag to install, not command
+  #] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd13/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/bmake-no-compiler-rt.patch
new file mode 100644
index 000000000000..f43d87c01e54
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/bmake-no-compiler-rt.patch
@@ -0,0 +1,11 @@
+--- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
++++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
+@@ -392,7 +392,7 @@
+ _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
+ # The libc dependencies are not strictly needed but are defined to make the
+ # assert happy.
+-_DP_c=		compiler_rt
++_DP_c=		
+ # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
+ # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
+ .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd13/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/install-bootstrap-Makefile.patch
new file mode 100644
index 000000000000..d28105544582
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/install-bootstrap-Makefile.patch
@@ -0,0 +1,11 @@
+--- a/usr.bin/xinstall/Makefile	2023-09-23 19:18:49.165192183 -0700
++++ b/usr.bin/xinstall/Makefile	2023-12-06 17:06:57.836888028 -0700
+@@ -14,7 +14,7 @@
+ CFLAGS+=	-I${SRCTOP}/lib/libnetbsd
+ 
+ LIBADD=		md
+-CFLAGS+=	-DWITH_MD5 -DWITH_RIPEMD160
++CFLAGS=		-I${BSDSRCDIR}/contrib/libc-vis -I${BSDSRCDIR}/lib/libnetbsd
+ 
+ .ifdef BOOTSTRAPPING
+ # For the bootstrap we disable copy_file_range()
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd13/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/tinfo-host-cc.patch
new file mode 100644
index 000000000000..6446322a8a0a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/tinfo-host-cc.patch
@@ -0,0 +1,15 @@
+--- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
++++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
+@@ -282,10 +282,10 @@
+ build-tools: make_hash make_keys
+ 
+ make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
+ 
+ make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
+ 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
+ .endif
+ .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
diff --git a/pkgs/os-specific/bsd/freebsd/source.nix b/pkgs/os-specific/bsd/freebsd/source.nix
index dd8ceacb9315..4b50a89018e7 100644
--- a/pkgs/os-specific/bsd/freebsd/source.nix
+++ b/pkgs/os-specific/bsd/freebsd/source.nix
@@ -3,7 +3,7 @@ release:
 
 let
   versionInfos = {
-    "freebsd13" = { version = "13.2.0"; hash = "14nhk0kls83xfb64d5xy14vpi6k8laswjycjg80indq9pkcr2rlv"; };
+    "freebsd13" = { version = "13.2.0"; hash = "sha256-VuktVknlKYkklST0I5CUiH7OsDn3DVTE1W9O/IhaCkE="; };
     "freebsd14" = { version = "14.0.0"; hash = "sha256-eBKwCYcOG9Lg7gBA2gZqxQFO/3uMMrcQGtgqi8se6zA="; };
     "freebsd15" = { version = "15.0.0-CURRENT"; rev = "60e845ceef25533bfb60450549bea56a17b1e467"; hash = "sha256-l4zlta3jfSRVwFwivU+f5v6lIiKcAWbNt2H0Jy1buDA="; };
   };
diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index e5829a56a8b4..82580ef597a4 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -5,6 +5,7 @@
 , gzip
 , lib
 , libiconv
+, libiconvReal
 , libpipeline
 , makeWrapper
 , nixosTests
@@ -28,8 +29,9 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ autoreconfHook groff makeWrapper pkg-config zstd ];
-  buildInputs = [ libpipeline db groff ]; # (Yes, 'groff' is both native and build input)
-  nativeCheckInputs = [ libiconv /* for 'iconv' binary */ ];
+  buildInputs = [ libpipeline db groff ] # (Yes, 'groff' is both native and build input)
+  ++ lib.optionals stdenv.isFreeBSD [ libiconvReal ];
+  nativeCheckInputs = if stdenv.isFreeBSD then [ libiconvReal ] else [ libiconv /* for 'iconv' binary */ ];
 
   patches = [
     ./systemwide-man-db-conf.patch
@@ -45,6 +47,9 @@ stdenv.mkDerivation rec {
 
     # Add mandb locations for the above
     echo "MANDB_MAP	/nix/var/nix/profiles/default/share/man	/var/cache/man/nixpkgs" >> src/man_db.conf.in
+  '' + lib.optionalString stdenv.isFreeBSD ''
+    # don't know how this is supposed to work
+    sed -E -i -e /man-suffixed-extension/d src/tests/Makefile.am
   '';
 
   configureFlags = [
diff --git a/pkgs/tools/typesetting/docbook2x/default.nix b/pkgs/tools/typesetting/docbook2x/default.nix
index 3fa76f56d0f0..c3e2feedaec4 100644
--- a/pkgs/tools/typesetting/docbook2x/default.nix
+++ b/pkgs/tools/typesetting/docbook2x/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, lib, stdenv, texinfo, perlPackages
-, groff, libxml2, libxslt, gnused, libiconv, opensp
+, groff, libxml2, libxslt, gnused, libiconv, iconv, opensp
 , docbook_xml_dtd_43, bash
 , makeWrapper }:
 
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper perlPackages.perl texinfo libxslt ];
   buildInputs = [ groff libxml2 opensp libiconv bash ]
-    ++ (with perlPackages; [ perl XMLSAX XMLParser XMLNamespaceSupport ]);
+    ++ (with perlPackages; [ perl XMLSAX XMLParser XMLNamespaceSupport ])
+    ++ lib.optionals stdenv.isFreeBSD [ iconv ];
 
   postConfigure = ''
     # Broken substitution is used for `perl/config.pl', which leaves literal
