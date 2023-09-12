From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] whack freebsd with a stick
Date: Tue, 12 Sep 2023 18:28:52 +0000
Message-ID: <254801.patch.84f82770621d@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/84f82770621d821bc6acb823213dbcfdf0126f1e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch cpio so stdenv builds

flail wildly

aaaaaaaa

BOOT

WE HAVE ACHIEVED HELLO

clean up some spurious diffs

Trying to get rust bootstrap to work...
---
 lib/attrsets.nix                              |  4 ++-
 lib/systems/doubles.nix                       |  1 +
 lib/systems/examples.nix                      |  2 +-
 lib/systems/parse.nix                         |  1 +
 pkgs/build-support/cc-wrapper/default.nix     |  1 +
 pkgs/development/compilers/rust/rustc.nix     |  1 +
 .../tools/misc/pkg-config/default.nix         |  1 +
 pkgs/stdenv/default.nix                       |  2 +-
 pkgs/stdenv/freebsd/default.nix               | 33 ++++++++++++++-----
 pkgs/stdenv/freebsd/trivial-bootstrap.sh      |  6 ++--
 pkgs/stdenv/freebsd/trivial-builder.nix       |  3 +-
 pkgs/stdenv/freebsd/trivial-builder.sh        |  4 +++
 pkgs/top-level/all-packages.nix               | 24 +++++++++-----
 13 files changed, 60 insertions(+), 23 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 99b686918453..15b26ebd9dea 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1081,7 +1081,9 @@ rec {
        getOutput :: String -> Derivation -> String
   */
   getOutput = output: pkg:
-    if ! pkg ? outputSpecified || ! pkg.outputSpecified
+    if pkg == null
+      then "null"
+      else if ! pkg ? outputSpecified || ! pkg.outputSpecified
       then pkg.${output} or pkg.out or pkg
       else pkg;
 
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 13f029ee1f40..65a643925e38 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -14,6 +14,7 @@ let
 
     # FreeBSD
     "i686-freebsd13" "x86_64-freebsd13"
+    "i686-freebsd14" "x86_64-freebsd14"
 
     # Genode
     "aarch64-genode" "i686-genode" "x86_64-genode"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 75578b974945..d085d2b70795 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -323,7 +323,7 @@ rec {
   # BSDs
 
   x86_64-freebsd = {
-    config = "x86_64-unknown-freebsd13";
+    config = "x86_64-freebsd13";
     useLLVM = true;
   };
 
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index b69ad669e187..e55b27b66ebe 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -297,6 +297,7 @@ rec {
     # config string is paramount.
     freebsd12 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 12; };
     freebsd13 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 13; };
+    freebsd14 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 14; };
     linux    = { execFormat = elf;     families = { }; };
     netbsd   = { execFormat = elf;     families = { inherit bsd; }; };
     none     = { execFormat = unknown; families = { }; };
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 56075a032971..f71a3a9ec555 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -103,6 +103,7 @@ let
   useGccForLibs = useCcForLibs
     && libcxx == null
     && !stdenv.targetPlatform.isDarwin
+    && !stdenv.targetPlatform.isFreeBSD
     && !(stdenv.targetPlatform.useLLVM or false)
     && !(stdenv.targetPlatform.useAndroidPrebuilt or false)
     && !(stdenv.targetPlatform.isiOS or false)
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 697770a86088..84d4c8220d0a 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -288,6 +288,7 @@ in stdenv.mkDerivation (finalAttrs: {
       # https://doc.rust-lang.org/nightly/rustc/platform-support.html
       "x86_64-darwin" "i686-darwin" "aarch64-darwin"
       "i686-freebsd13" "x86_64-freebsd13"
+      "i686-freebsd14" "x86_64-freebsd14"
       "x86_64-solaris"
       "aarch64-linux" "armv6l-linux" "armv7l-linux" "i686-linux"
       "loongarch64-linux" "powerpc64-linux" "powerpc64le-linux"
diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
index 663f3184b221..0527cc5b2704 100644
--- a/pkgs/development/tools/misc/pkg-config/default.nix
+++ b/pkgs/development/tools/misc/pkg-config/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-internal-glib" ]
     ++ lib.optionals (stdenv.isSunOS) [ "--with-libiconv=gnu" "--with-system-library-path" "--with-system-include-path" "CFLAGS=-DENABLE_NLS" ]
+    ++ lib.optionals (stdenv.cc.isClang) [ "CFLAGS=-Wno-int-conversion" ]
        # Can't run these tests while cross-compiling
     ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
        [ "glib_cv_stack_grows=no"
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 6cc1339752af..5f79cbc9c3cf 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -40,10 +40,10 @@ in
   else if config ? replaceStdenv then stagesCustom
   else if localSystem.isLinux then stagesLinux
   else if localSystem.isDarwin then stagesDarwin
+  else if localSystem.isFreeBSD then stagesFreeBSD
   else # misc special cases
   { # switch
     x86_64-solaris = stagesNix;
     i686-cygwin = stagesNative;
     x86_64-cygwin = stagesNative;
-    x86_64-freebsd = stagesFreeBSD;
   }.${localSystem.system} or stagesNative
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index de6608587605..fb11380692a7 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -109,6 +109,17 @@ let inherit (localSystem) system;
                         "--without-libintl-prefix"
                         "--without-libiconv-prefix"
                       ];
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
     };
     sed = trivialBuilder rec {
       inherit (localSystem) system;
@@ -163,6 +174,13 @@ let inherit (localSystem) system;
                         "--with-ca-bundle=${cacert}"
                       ];
     };
+    zlib = trivialBuilder rec {
+      inherit (localSystem) system;
+      name = "zlib";
+      ver = "1.2.13";
+      url = "https://github.com/madler/zlib/releases/download/v${ver}/zlib-${ver}.tar.gz";
+      sha256 = "s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=";
+    };
     bashExe = "${bash}/bin/bash";
 in
 [
@@ -173,15 +191,17 @@ in
     bootstrapTools = derivation ({
       inherit system;
       inherit make bash coreutils findutils
-        diffutils grep patch gawk cpio sed
-        curl;
+        diffutils grep patch gawk cpio tar sed
+        curl zlib;
 
       name = "trivial-bootstrap-tools";
+      version = "9.9.9";
       builder = bashExe;
       args = [ ./trivial-bootstrap.sh ];
       buildInputs = [ make ];
       mkdir = "/bin/mkdir";
       ln = "/bin/ln";
+      outputs = [ "out" ];
     } // lib.optionalAttrs config.contentAddressedByDefault {
       __contentAddressed = true;
       outputHashAlgo = "sha256";
@@ -208,7 +228,7 @@ in
       inherit config;
       initialPath = [ "/" "/usr" ];
       shell = "${bootstrapTools}/bin/bash";
-      fetchurlBoot = null;
+      fetchurlBoot = fetchurl;
       cc = null;
       overrides = self: super: {
       };
@@ -251,11 +271,8 @@ in
         buildPackages = {
           inherit (prevStage) stdenv;
         };
-        cc           = {
-          name    = "clang-9.9.9";
-          cc      = "/usr";
-          outPath = prevStage.bootstrapTools;
-        };
+        cc = prevStage.bootstrapTools;
+        zlib = prevStage.bootstrapTools;
         isClang      = true;
         bintools = import ../../build-support/bintools-wrapper {
           inherit lib;
diff --git a/pkgs/stdenv/freebsd/trivial-bootstrap.sh b/pkgs/stdenv/freebsd/trivial-bootstrap.sh
index 34b4dbabc2bb..c7819ec0177e 100644
--- a/pkgs/stdenv/freebsd/trivial-bootstrap.sh
+++ b/pkgs/stdenv/freebsd/trivial-bootstrap.sh
@@ -17,7 +17,7 @@ ln () {
     fi
   fi
   if test ! -f "$1"; then
-    echo Target "$2" does not exist
+    echo Source "$1" does not exist
     exit 1
   fi
   # TODO: check that destination directory exists
@@ -78,7 +78,7 @@ ln /bin/ps
 ln /bin/hostname
 ln /usr/bin/cmp
 ln $sed/bin/sed
-ln /usr/bin/tar tar
+ln $tar/bin/tar tar
 ln $gawk/bin/gawk
 ln $gawk/bin/gawk awk
 ln $cpio/bin/cpio
@@ -94,7 +94,7 @@ ln /usr/bin/which which
 # pkg info -l binutils | grep usr/local/bin
 ln /usr/bin/addr2line
 ln /usr/bin/ar
-ln /usr/bin/as
+#ln /usr/bin/as
 ln /usr/bin/c++filt
 #ln /usr/bin/dwp
 #ln /usr/bin/elfedit
diff --git a/pkgs/stdenv/freebsd/trivial-builder.nix b/pkgs/stdenv/freebsd/trivial-builder.nix
index 64265081f542..72b169d7b580 100644
--- a/pkgs/stdenv/freebsd/trivial-builder.nix
+++ b/pkgs/stdenv/freebsd/trivial-builder.nix
@@ -1,4 +1,4 @@
-{ system, name, ver, url, sha256, configureArgs ? [], executable ? false } :
+{ system, name, ver, url, sha256, configureArgs ? [], executable ? false, patches ? [] } :
 
 let fetchURL = import <nix/fetchurl.nix>;
 
@@ -10,4 +10,5 @@ in derivation {
     inherit url sha256 executable;
   };
   builder = ./trivial-builder.sh;
+  patches = builtins.map (patch: fetchURL ({ executable = false; } // patch)) patches;
 }
diff --git a/pkgs/stdenv/freebsd/trivial-builder.sh b/pkgs/stdenv/freebsd/trivial-builder.sh
index ac5601b5ba0c..3dffe21d16f2 100755
--- a/pkgs/stdenv/freebsd/trivial-builder.sh
+++ b/pkgs/stdenv/freebsd/trivial-builder.sh
@@ -4,6 +4,10 @@ export PATH=/bin:/sbin:/usr/bin:/usr/sbin
 
 tar -zxvf $src
 cd $dname
+
+for PATCH in $patches; do
+    patch <$PATCH
+done
 mkdir -p $out/bin
 ./configure --prefix=$out $configureArgs
 make
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8453d6c96335..abaea7d95c31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -194,7 +194,7 @@ with pkgs;
       pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
       autoPatchelfScript = ../build-support/setup-hooks/auto-patchelf.py;
     };
-    meta.platforms = lib.platforms.linux;
+    meta.platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   } ../build-support/setup-hooks/auto-patchelf.sh;
 
   tomato-c = callPackage ../applications/misc/tomato-c { };
@@ -1192,7 +1192,7 @@ with pkgs;
             fetchurl = stdenv.fetchurlBoot;
           };
         });
-        perl = buildPackages.perl.override { fetchurl = stdenv.fetchurlBoot; };
+        perl = buildPackages.perl.override { inherit zlib; fetchurl = stdenv.fetchurlBoot; };
         openssl = buildPackages.openssl.override {
           fetchurl = stdenv.fetchurlBoot;
           buildPackages = {
@@ -1203,6 +1203,7 @@ with pkgs;
               gmp = null;
               aclSupport = false;
               attrSupport = false;
+              autoreconfHook = null;
             };
             inherit perl;
           };
@@ -17444,11 +17445,12 @@ with pkgs;
     , nixSupport ? {}
     , ...
     } @ extraArgs:
-      callPackage ../build-support/cc-wrapper (let self = {
+      callPackage ../build-support/cc-wrapper (let self = rec {
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
     noLibc = !self.nativeLibc && (self.libc == null);
+    propagateDoc = if nativeTools then false else stdenv.cc.propagateDoc;
 
     isGNU = cc.isGNU or false;
     isClang = cc.isClang or false;
@@ -17465,12 +17467,12 @@ with pkgs;
     , libc ? if stdenv.targetPlatform != stdenv.hostPlatform then libcCross else stdenv.cc.libc
     , ...
     } @ extraArgs:
-      callPackage ../build-support/bintools-wrapper (let self = {
+      callPackage ../build-support/bintools-wrapper (let self = rec {
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
-
-    noLibc = (self.libc == null);
+    propagateDoc = if nativeTools then false else stdenv.cc.propagateDoc;
+    noLibc = !self.nativeLibc && (self.libc == null);
 
     inherit bintools libc;
     inherit (darwin) postLinkSignHook signingUtils;
@@ -23184,9 +23186,15 @@ with pkgs;
   # We also provide `libiconvReal`, which will always be a standalone libiconv,
   # just in case you want it regardless of platform.
   libiconv =
-    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" ]
+    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" "fblibc" ]
       then libcIconv (if stdenv.hostPlatform != stdenv.buildPlatform
-        then libcCross
+          then libcCross
+        else if stdenv.cc.nativeLibc
+          then {
+            pname = "libc-${stdenv.hostPlatform.system}";
+            version = "native";
+            dev = stdenv.cc.nativePrefix;
+          }
         else stdenv.cc.libc)
     else if stdenv.hostPlatform.isDarwin
       then darwin.libiconv
