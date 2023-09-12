From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] will this work...?
Date: Tue, 12 Sep 2023 18:28:56 +0000
Message-ID: <254801.patch.a8fcd39b9265@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/a8fcd39b9265019d391c7bd6fd3f7483dc39c0e3
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/default.nix       | 129 ++++++++++++--------------
 pkgs/stdenv/freebsd/world-builder.sh  |  38 +++++++-
 pkgs/tools/misc/findutils/default.nix |   1 +
 3 files changed, 99 insertions(+), 69 deletions(-)

diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index ae820a356b3a..5aada7c52fd1 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -30,7 +30,7 @@ in
       fetchurlBoot = fetchurl;
       cc = null;
       overrides = self: super: {
-        inherit world hostTools;
+        inherit fbworld hostTools;
       };
     };
 
@@ -40,18 +40,21 @@ in
       curl = hostTools;
     };
 
-    world = derivation (rec {
+    fbworld = derivation (rec {
       inherit system;
-      name = "world";
-      pname = "world";
+      name = "fbworld";
+      pname = "fbworld";
       version = "14.0-CURRENT";
       rev = "d1d7a273707a50d4ad1691b2c4dbf645dfa253ea";
       src = fetchurl {
         url = "https://github.com/freebsd/freebsd-src/archive/${rev}.tar.gz";
         sha256 = "sha256-D7pTkW4DLKqS/HxyERI/oUh+/Qh/5ri5Z3O5RcooUVI=";
       };
+      outputs = ["lib" "out" "corebin" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
       dname = "freebsd-src-${rev}";
       builder = ./world-builder.sh;
+      patchelf = "${patchelf_}/bin/patchelf";
+      #readelf = "${hostTools}/bin/readelf";
     });
 
     gmake = trivialBuilder rec {
@@ -239,24 +242,13 @@ in
       make = "${gmake}/bin/make";
     };
 
-    patchelf = trivialBuilder rec {
+    patchelf_ = trivialBuilder rec {
       inherit (localSystem) system;
       name = "patchelf";
       ver = "0.15.0";
       url = "https://github.com/NixOS/${name}/releases/download/${ver}/${name}-${ver}.tar.bz2";
       sha256 = "9ANtPuTY4ijewb7/8PbkbYpA6eVw4AaOOdd+YuLIvcI=";
     };
-
-    world-patched = derivation ({
-      inherit system world;
-      name = "world-patched";
-      pname = "world-patched";
-      version = "14.0-CURRENT";
-      builder = ./world-patcher.sh;
-      outputs = ["lib" "corebin" "etc" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
-      patchelf = "${patchelf}/bin/patchelf";
-      readelf = "${hostTools}/bin/readelf";
-    });
   })
 
   (prevStage: rec {
@@ -265,7 +257,7 @@ in
     stdenv = import ../generic rec {
         name = "stdenv-freebsd-boot-1";
         inherit config;
-        initialPath = [ prevStage.coreutils prevStage.tar prevStage.findutils prevStage.gmake prevStage.sed prevStage.patchelf prevStage.grep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.world-patched.sh prevStage.world-patched.zip ];
+        initialPath = [ prevStage.coreutils prevStage.tar prevStage.findutils prevStage.gmake prevStage.sed prevStage.patchelf_ prevStage.grep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.fbworld.sh prevStage.fbworld.zip ];
         extraNativeBuildInputs = [];
         inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
         shell = "${prevStage.bash}/bin/bash";
@@ -273,8 +265,8 @@ in
           inherit lib;
           name = "stdenv-freebsd-boot-1-cc-wrapper";
           stdenvNoCC = prevStage.stdenv;
-          cc = prevStage.world-patched.cc;
-          libc = prevStage.world-patched.lib;
+          cc = prevStage.fbworld.cc;
+          libc = prevStage.fbworld.lib;
           gnugrep = prevStage.grep;
           coreutils = prevStage.coreutils;
           nativeTools = false;
@@ -284,7 +276,7 @@ in
             inherit lib;
             stdenvNoCC = prevStage.stdenv;
             name = "stdenv-freebsd-boot-1-bintools-wrapper";
-            libc = prevStage.world-patched.lib;
+            libc = prevStage.fbworld.lib;
             propagateDoc = false;
             nativeTools = false;
             nativeLibc = false;
@@ -300,56 +292,57 @@ in
         };
 
         overrides = self: super: ({
-          world-patched = prevStage.world-patched;
-          curl = prevStage.hostTools;
+          fbworld = prevStage.fbworld;
+          #curl = prevStage.hostTools;
           fetchurl = prevStage.fetchurl;
-          xz = super.xz.overrideAttrs {
-            NIX_DEBUG=1;
-          };
         });
       };
   })
 
-  #(prevStage: rec {
-  #  inherit config overlays;
+  (prevStage: rec {
+    inherit config overlays;
 
-  #  stdenv = import ../generic rec {
-  #    name = "stdenv-freebsd-boot-2";
-  #    inherit config;
-  #    initialPath = [ prevStage.boot-coreutils prevStage.boot-tar ];
-  #    inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
-  #    shell = "${prevStage.hostTools}/bin/bash";
-  #    cc = import ../../build-support/cc-wrapper ({
-  #      inherit lib;
-  #      name = "stdenv-freebsd-boot-2-cc-wrapper";
-  #      stdenvNoCC = prevStage.stdenv;
-  #      cc = prevStage.world-patched;
-  #      libc = prevStage.world-patched;
-  #      coreutils = prevStage.world-patched;
-  #      gnugrep = prevStage.gnugrep;
-  #      nativeTools = false;
-  #      nativeLibc = false;
-  #      isClang = true;
-  #      #bintools = prevStage.bintools;
-  #      bintools = import ../../build-support/bintools-wrapper {
-  #        inherit lib;
-  #        stdenvNoCC = prevStage.stdenv;
-  #        name = "stdenv-freebsd-boot-2-bintools-wrapper";
-  #        libc = prevStage.world-patched;
-  #        propagateDoc = false;
-  #        nativeTools = false;
-  #        nativeLibc = false;
-  #        bintools = prevStage.bintools-unwrapped;
-  #        coreutils = prevStage.world-patched;
-  #        gnugrep = prevStage.grep;
-  #      };
-  #    });
-  #    fetchurlBoot = prevStage.curl;
-  #    overrides = self: super: {
-  #      inherit (prevStage) world-patched gnutgrep bintools;
-  #    };
-  #  };
-  #})
+    stdenv = import ../generic rec {
+      name = "stdenv-freebsd-boot-2";
+      inherit config;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz  ];
+      inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
+      shell = "${prevStage.bash}/bin/bash";
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib;
+        name = "stdenv-freebsd-boot-2-cc-wrapper";
+        stdenvNoCC = prevStage.stdenv;
+        cc = prevStage.fbworld.cc;
+        libc = prevStage.fbworld.lib;
+        coreutils = prevStage.coreutils;
+        gnugrep = prevStage.gnugrep;
+        nativeTools = false;
+        nativeLibc = false;
+        isClang = true;
+        #bintools = prevStage.bintools;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib;
+          stdenvNoCC = prevStage.stdenv;
+          name = "stdenv-freebsd-boot-2-bintools-wrapper";
+          libc = prevStage.fbworld.lib;
+          propagateDoc = false;
+          nativeTools = false;
+          nativeLibc = false;
+          bintools = prevStage.bintools-unwrapped;
+          coreutils = prevStage.coreutils;
+          gnugrep = prevStage.gnugrep;
+        };
+      });
+        fetchurlBoot = import ../../build-support/fetchurl {
+          inherit lib;
+          stdenvNoCC = stdenv;
+          curl = prevStage.curl;
+        };
+      overrides = self: super: {
+        inherit (prevStage) fbworld bash;
+      };
+    };
+  })
 
   #(prevStage: rec {
   #  inherit config overlays;
@@ -357,16 +350,16 @@ in
   #  stdenv = import ../generic rec {
   #    name = "stdenv-freebsd";
   #    inherit config;
-  #    initialPath = [ prevStage.world-patched ];
+  #    initialPath = [ prevStage.fbworld ];
   #    inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
   #    shell = prevStage.bash;
   #    cc = import ../../build-support/cc-wrapper ({
   #      inherit lib;
   #      name = "stdenv-freebsd-cc-wrapper";
   #      stdenvNoCC = prevStage.stdenv;
-  #      cc = prevStage.world-patched;
-  #      libc = prevStage.world-patched;
-  #      coreutils = prevStage.world-patched;
+  #      cc = prevStage.fbworld;
+  #      libc = prevStage.fbworld;
+  #      coreutils = prevStage.fbworld;
   #      gnugrep = prevStage.gnugrep;
   #      nativeTools = false;
   #      nativeLibc = false;
diff --git a/pkgs/stdenv/freebsd/world-builder.sh b/pkgs/stdenv/freebsd/world-builder.sh
index 22da797d705c..e1983ead0fd5 100755
--- a/pkgs/stdenv/freebsd/world-builder.sh
+++ b/pkgs/stdenv/freebsd/world-builder.sh
@@ -7,4 +7,40 @@ export MAKEOBJDIRPREFIX="$(realpath obj)"
 tar -zxvf $src
 cd $dname
 
-make world DESTDIR=$out -j $NIX_BUILD_CORES -DNO_ROOT MK_BOOT=no # CFLAGS.amd64=-fPIC
+make world DESTDIR=$out -j $NIX_BUILD_CORES -DNO_ROOT
+
+mkdir -p $corebin/bin $lib/lib $cc $sh $zip
+ln -s $out/bin/* $corebin/bin
+ln -s $out/sbin/* $corebin/bin
+ln -s $out/usr/bin/* $corebin/bin
+ln -s $out/usr/sbin/* $corebin/bin
+ln -s $out/lib/* $lib/lib
+ln -s $out/usr/lib/* $lib/lib
+ln -s $out/libexec $lib/libexec
+
+find $out/bin $out/sbin $out/usr/bin $out/usr/sbin -type f | while read FILE; do
+    INTERPRETER="$($patchelf --print-interpreter $FILE 2>/dev/null)"
+    if [ -n "$INTERPRETER" ]; then
+        INTERPRETER="$(echo "$INTERPRETER" | sed -e "s,^/libexec/,$out/libexec/,")"
+        $patchelf --set-interpreter $INTERPRETER --set-rpath $out/lib $FILE
+    fi
+    SHEBANG="$(head -n1 $FILE)"
+    if [ "$(echo "$SHEBANG" | cut -c -2)" = '#!' ]; then
+        TEMP=$(mktemp)
+        SHEBANG='#!'"$(echo "$SHEBANG" | cut -c 3- | sed -e "s,^/bin/,$out/bin/," -e "s,^/usr/bin/,$out/usr/bin/," -e "s,^/sbin/,$out/sbin/," -e "s,^/usr/sbin/,$out/usr/sbin/,")"
+        echo "$SHEBANG" >$TEMP
+        tail +2 $FILE >>$TEMP
+        mv $TEMP $FILE
+        chmod +x $FILE
+    fi
+done
+
+for f in cc clang clang++ ld ld.lld cpp ar; do
+    ln -s $corebin/bin/$f $cc/bin
+done
+for f in sh; do
+    ln -s $corebin/bin/$f $sh/bin
+done
+for f in gzip bzip2 xz gunzip unxz bzip2recover xzcat xzdec xzdiff xzegrep xzfgrep xzgrep xzless; do
+    ln -s $corebin/bin/$f $zip/bin
+done
diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index b37eaeaea1be..b3810892ce03 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   # Since glibc-2.25 the i686 tests hang reliably right after test-sleep.
   doCheck
     =  !stdenv.hostPlatform.isDarwin
+    && !stdenv.hostPlatform.isFreeBSD
     && !(stdenv.hostPlatform.libc == "glibc" && stdenv.hostPlatform.isi686)
     && (stdenv.hostPlatform.libc != "musl")
     && stdenv.hostPlatform == stdenv.buildPlatform;
