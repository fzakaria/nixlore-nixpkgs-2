From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libtool: fix /usr/bin/file impurity
Date: Fri, 01 Apr 2022 21:52:04 +0000
Message-ID: <166879.patch.2068b4c4cb2f@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879/commits/2068b4c4cb2f07c293093659051fd71aedb937b4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libtool's libtool.m4 script assumes that `file` is available, and can
be found at `/usr/bin/file` (this path is hardwired).  Furthermore,
the script with this assumption is vendored into the ./configure
scripts of an enormous number of packages.

The use of /usr/bin/file in ./configure scripts only affects sandboxed
cross-builds to a x86_64-linux host as well as any sandboxed build
(cross or native) to these hosts: x86_64-freebsd, *-hpux, *-irix,
mips64*-linux, powerpc*-linux, s390x-linux, s390x-tpf, sparc-linux,
and *-solaris.

This commit adds `replaceUsrBinFile`, which will check the ./configure
script to see if it vendors a pre-version-2.4.7 copy of libtool.m4.
If it does, it will `substituteInPlace` the use of `/usr/bin/file`
with `${buildPackages.file}/bin/file`.

If a pre-version-2.4.7 copy of libtool.m4 is *not* vendored then
replaceUsrBinFile will cause the build to fail -- this ensures that
replaceUsrBinFile gets removed as upstream packages gradually upgrade
to a fixed version of libtool and re-run autoconf.

This commit allows the following commands to complete, which should
enable Hydra to produce bootstrap-files for mips64el:

```
  nix-build \
    --option sandbox true \
    --option sandbox-fallback false \
    pkgs/top-level/release-cross.nix \
    -A bootstrapTools.mips64el-linux-gnuabi64.build

  nix-build \
    --option sandbox true \
    --option sandbox-fallback false \
    . \
    -A pkgsCross.mips64el-linux-gnuabi64.nix_2_4
```

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/expat/default.nix  |  3 +++
 pkgs/development/libraries/gmp/6.x.nix        |  3 ++-
 pkgs/development/libraries/isl/generic.nix    |  3 +++
 pkgs/development/libraries/libffi/default.nix |  3 +++
 .../development/libraries/libidn2/default.nix | 15 +++++++++++--
 pkgs/development/libraries/libmpc/default.nix |  3 +++
 .../libraries/libunistring/default.nix        |  6 +++++-
 pkgs/development/libraries/mpfr/default.nix   |  6 +++++-
 pkgs/development/libraries/pcre/default.nix   |  3 +++
 .../tools/misc/pkg-config/default.nix         |  6 +++++-
 pkgs/tools/compression/xz/default.nix         |  3 +++
 pkgs/tools/misc/file/default.nix              |  5 +++++
 pkgs/tools/networking/curl/default.nix        |  3 ++-
 pkgs/top-level/all-packages.nix               | 21 +++++++++++++++++++
 14 files changed, 76 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/expat/default.nix b/pkgs/development/libraries/expat/default.nix
index a05f3b71fb46..eada6d241b15 100644
--- a/pkgs/development/libraries/expat/default.nix
+++ b/pkgs/development/libraries/expat/default.nix
@@ -7,6 +7,7 @@
 , haskellPackages
 , luaPackages
 , ocamlPackages
+, replaceUsrBinFile
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -26,6 +27,8 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ]; # TODO: fix referrers
   outputBin = "dev";
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   configureFlags = lib.optional stdenv.isFreeBSD "--with-pic";
 
   outputMan = "dev"; # tiny page for a dev tool
diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index af4f15a151f0..7ea7a2dc515c 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -2,6 +2,7 @@
 , cxx ? !stdenv.hostPlatform.useAndroidPrebuilt && !stdenv.hostPlatform.isWasm
 , buildPackages
 , withStatic ? stdenv.hostPlatform.isStatic
+, replaceUsrBinFile
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -29,7 +30,7 @@ let self = stdenv.mkDerivation rec {
   passthru.static = self.out;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ m4 ];
+  nativeBuildInputs = [ m4 replaceUsrBinFile ];
 
   configureFlags = [
     "--with-pic"
diff --git a/pkgs/development/libraries/isl/generic.nix b/pkgs/development/libraries/isl/generic.nix
index 0a8c89d88ad3..7758de7a489d 100644
--- a/pkgs/development/libraries/isl/generic.nix
+++ b/pkgs/development/libraries/isl/generic.nix
@@ -6,6 +6,7 @@
 }:
 
 { lib, stdenv, fetchurl, gmp
+, replaceUsrBinFile
 }:
 
 stdenv.mkDerivation {
@@ -18,6 +19,8 @@ stdenv.mkDerivation {
 
   inherit patches;
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   buildInputs = [ gmp ];
 
   inherit configureFlags;
diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index 6a22d585fbc8..83468342b179 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -3,6 +3,7 @@
 
 , doCheck ? true # test suite depends on dejagnu which cannot be used during bootstrapping
 , dejagnu
+, replaceUsrBinFile
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -23,6 +24,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" "man" "info" ];
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   configureFlags = [
     "--with-gcc-arch=generic" # no detection of -march= or -mtune=
     "--enable-pax_emutramp"
diff --git a/pkgs/development/libraries/libidn2/default.nix b/pkgs/development/libraries/libidn2/default.nix
index d8294f56adc3..cd69cc742dc0 100644
--- a/pkgs/development/libraries/libidn2/default.nix
+++ b/pkgs/development/libraries/libidn2/default.nix
@@ -1,4 +1,6 @@
-{ fetchurl, lib, stdenv, libiconv, libunistring, help2man, texinfo, buildPackages }:
+{ fetchurl, lib, stdenv, libiconv, libunistring, help2man, texinfo, buildPackages
+, autoreconfHook
+}:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
@@ -20,9 +22,18 @@ stdenv.mkDerivation rec {
 
   patches = optional stdenv.isDarwin ./fix-error-darwin.patch;
 
+  # hack found here: https://github.com/sethrj/spack/commit/93393fe2f510a8ed9ace65534ee80e5433e19943
+  # works around the fact that autoreconf'ing libidn2 causes it to insist on gtk-doc being present
+  GTKDOCIZE = "echo";
+
   # The above patch causes the documentation to be regenerated, so the
   # documentation tools are required.
-  nativeBuildInputs = optionals stdenv.isDarwin [ help2man texinfo ];
+  nativeBuildInputs = [
+    autoreconfHook buildPackages.pkg-config
+  ] ++ optionals stdenv.isDarwin [
+    help2man texinfo
+  ];
+
   buildInputs = [ libunistring ] ++ optional stdenv.isDarwin libiconv;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
diff --git a/pkgs/development/libraries/libmpc/default.nix b/pkgs/development/libraries/libmpc/default.nix
index 2dede1f976d2..98e7040dda8c 100644
--- a/pkgs/development/libraries/libmpc/default.nix
+++ b/pkgs/development/libraries/libmpc/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl
 , gmp, mpfr
+, replaceUsrBinFile
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "0n846hqfqvmsmim7qdlms0qr86f1hck19p12nq3g3z2x74n3sl0p";
   };
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   buildInputs = [ gmp mpfr ];
 
   doCheck = true; # not cross;
diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
index 01b302abd68e..30c2cc2515d2 100644
--- a/pkgs/development/libraries/libunistring/default.nix
+++ b/pkgs/development/libraries/libunistring/default.nix
@@ -1,4 +1,6 @@
-{ fetchurl, lib, stdenv, libiconv }:
+{ fetchurl, lib, stdenv, libiconv
+, replaceUsrBinFile
+}:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
@@ -14,6 +16,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-PAGEwOSS18IIzjHSXdHSxY8MPtbLvgMsWySM3a0xhUQ=";
   };
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   outputs = [ "out" "dev" "info" "doc" ];
 
   propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;
diff --git a/pkgs/development/libraries/mpfr/default.nix b/pkgs/development/libraries/mpfr/default.nix
index fc7eeeab9420..239b6280ba73 100644
--- a/pkgs/development/libraries/mpfr/default.nix
+++ b/pkgs/development/libraries/mpfr/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchurl, gmp }:
+{ lib, stdenv, fetchurl, gmp
+, replaceUsrBinFile
+}:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
@@ -19,6 +21,8 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" "doc" "info" ];
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   # mpfr.h requires gmp.h
   propagatedBuildInputs = [ gmp ];
 
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index 5fc8d496ba91..7ad773068aec 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchurl
 , pcre, windows ? null
 , variant ? null
+, replaceUsrBinFile
 }:
 
 with lib;
@@ -18,6 +19,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Ta5v3NK7C7bDe1+Xwzwr6VTadDmFNpzdrDVG4yGL/7g=";
   };
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   outputs = [ "bin" "dev" "out" "doc" "man" ];
 
   # Disable jit on Apple Silicon, https://github.com/zherczeg/sljit/issues/51
diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
index b0b3115700fb..11d991647201 100644
--- a/pkgs/development/tools/misc/pkg-config/default.nix
+++ b/pkgs/development/tools/misc/pkg-config/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchurl, libiconv, vanilla ? false }:
+{ lib, stdenv, fetchurl, libiconv, vanilla ? false
+, replaceUsrBinFile
+}:
 
 with lib;
 
@@ -24,6 +26,8 @@ stdenv.mkDerivation rec {
     rm -f check/check-requires-private check/check-gtk check/missing
   '';
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   buildInputs = optional (stdenv.isCygwin || stdenv.isDarwin || stdenv.isSunOS) libiconv;
 
   configureFlags = [ "--with-internal-glib" ]
diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
index 8304c34af897..9fe5065df86f 100644
--- a/pkgs/tools/compression/xz/default.nix
+++ b/pkgs/tools/compression/xz/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl
 , enableStatic ? stdenv.hostPlatform.isStatic
+, replaceUsrBinFile
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "1ps2i8i212n0f4xpq6clp7h13q7m1y8slqvxha9i8d0bj0qgj5si";
   };
 
+  nativeBuildInputs = [ replaceUsrBinFile ];
+
   outputs = [ "bin" "dev" "out" "man" "doc" ];
 
   configureFlags = lib.optional enableStatic "--disable-shared";
diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index f2f66beffea2..ecbeb06c7974 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -1,5 +1,10 @@
 { lib, stdenv, fetchurl, file, zlib, libgnurx }:
 
+# Note: this package is used for bootstrapping fetchurl, and thus
+# cannot use fetchpatch! All mutable patches (generated by GitHub or
+# cgit) that are needed here should be included directly in Nixpkgs as
+# files.
+
 stdenv.mkDerivation rec {
   pname = "file";
   version = "5.41";
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index a7cac48d52d7..619eb4d99d44 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -24,6 +24,7 @@
 , wolfsslSupport ? false, wolfssl ? null
 , zlibSupport ? true, zlib ? null
 , zstdSupport ? false, zstd ? null
+, replaceUsrBinFile
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -76,7 +77,7 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ pkg-config perl ];
+  nativeBuildInputs = [ pkg-config perl replaceUsrBinFile ];
 
   # Zlib and OpenSSL must be propagated because `libcurl.la' contains
   # "-lz -lssl", which aren't necessary direct build inputs of
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3793bda8b94..cc8bf9b5dea2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -181,6 +181,26 @@ with pkgs;
       }
     '');
 
+  # libtool.m4 prior to version 2.4.7 invokes "/usr/bin/file", and is vendored into many ./configure scripts
+  replaceUsrBinFile =
+    makeSetupHook {}
+      (writeScript "fix-path-to-user-bin-file.sh" ''
+        postUnpackHooks+=(_fixPathToUserBinFile)
+        _fixPathToUserBinFile() {
+          if [ ! -f $sourceRoot/configure ] || \
+               ! ( grep -q 'Which release of libtool.m4 was used' $sourceRoot/configure ) || \
+               ! ( egrep -q "^macro_version='([01].|2.[0-3]|2.4.[0-6])" $sourceRoot/configure ) || \
+               ! ( grep -q /usr/bin/file $sourceRoot/configure )
+          then
+            echo "This package does not have a ./configure script which vendors a libtool.m4<=2.4.6."
+            echo "Therefore, it does not need the replaceUsrBinFile workaround.  Please remove replaceUsrBinFile"
+            echo "from the nativeBuildInputs."
+            exit -1
+          fi
+          substituteInPlace $sourceRoot/configure --replace /usr/bin/file ${buildPackages.file}/bin/file
+        }
+        '');
+
   addOpenGLRunpath = callPackage ../build-support/add-opengl-runpath { };
 
   quickemu = callPackage ../development/quickemu { };
@@ -5489,6 +5509,7 @@ with pkgs;
 
   file = callPackage ../tools/misc/file {
     inherit (windows) libgnurx;
+    fetchurl = stdenv.fetchurlBoot;
   };
 
   filegive = callPackage ../tools/networking/filegive { };
