From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] Seems to get pretty far
Date: Tue, 12 Sep 2023 18:28:57 +0000
Message-ID: <254801.patch.dd0a07d2886d@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/dd0a07d2886d0e067969bca0eb8d98528948f102
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/builder.nix          |   4 +
 pkgs/development/compilers/rust/1_74.nix      |   1 +
 pkgs/development/libraries/boost/generic.nix  |   2 +-
 pkgs/development/libraries/kerberos/krb5.nix  |   2 +-
 pkgs/development/tools/jq/default.nix         |   2 +-
 pkgs/stdenv/freebsd/default.nix               | 103 +++++++++++-------
 pkgs/stdenv/freebsd/unpack-source.sh          |  41 +++++++
 pkgs/stdenv/freebsd/world-builder.sh          |  36 ------
 pkgs/stdenv/freebsd/world-patcher.sh          |  59 +++++-----
 pkgs/tools/misc/expect/default.nix            |   5 +-
 pkgs/tools/misc/expect/link-unversioned.patch |  10 ++
 pkgs/tools/security/rhash/default.nix         |   2 +
 pkgs/tools/security/rhash/dont-fail-ln.patch  |   8 ++
 13 files changed, 170 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/stdenv/freebsd/unpack-source.sh
 create mode 100644 pkgs/tools/misc/expect/link-unversioned.patch
 create mode 100644 pkgs/tools/security/rhash/dont-fail-ln.patch

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 98525b5e237e..2b3c81944b2e 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -222,6 +222,10 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
     moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.dll" "''${!outputLib}"
     moveToOutput "share/gcc-*/python" "''${!outputLib}"
 
+    # Runtime libraries should need no runtime dependencies on $out
+    OUT_HASH="$(echo $out | sed -n "s|^$NIX_STORE/\\([a-z0-9]\{32\}\\)-.*|\1|p")"
+    sed -i -e "s|$OUT_HASH|eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee|g" $(find ''${!outputLib} -type f)
+
     if [ -z "$enableShared" ]; then
         moveToOutput "''${targetConfig+$targetConfig/}lib/lib*.a" "''${!outputLib}"
     fi
diff --git a/pkgs/development/compilers/rust/1_74.nix b/pkgs/development/compilers/rust/1_74.nix
index 6156576f4a8a..5930c616542a 100644
--- a/pkgs/development/compilers/rust/1_74.nix
+++ b/pkgs/development/compilers/rust/1_74.nix
@@ -51,6 +51,7 @@ import ./default.nix {
     aarch64-apple-darwin = "9c96e4c57328fb438ee2d87aa75970ce89b4426b49780ccb3c16af0d7c617cc6";
     powerpc64le-unknown-linux-gnu = "8fa215ee3e274fb64364e7084613bc570369488fa22cf5bc8e0fe6dc810fe2b9";
     riscv64gc-unknown-linux-gnu = "381379a2381835428b2e7a396b3046581517356b7cc851e39e385aebd5700623";
+    x86_64-unknown-freebsd = "f13b2c1c84aab582f963af135e8b410bc19d372eaf0e1540773a24bfbcfafa7f";
   };
 
   selectRustPackage = pkgs: pkgs.rust_1_74;
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 080c944c90f5..0dea2031d6f1 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -90,7 +90,7 @@ let
     ++ lib.optional (toolset != null) "toolset=${toolset}"
     ++ lib.optional (!enablePython) "--without-python"
     ++ lib.optional needUserConfig "--user-config=user-config.jam"
-    ++ lib.optional (stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) "pch=off"
+    ++ lib.optional ((stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) || stdenv.isFreeBSD) "pch=off"
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
     "threadapi=win32"
   ] ++ extraB2Args
diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index fdf01c195af5..c5e2ea804066 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     # See https://bbs.archlinux.org/viewtopic.php?pid=1576737#p1576737
     ++ lib.optionals staticOnly [ "--enable-static" "--disable-shared" ]
     ++ lib.optional withVerto "--with-system-verto"
-    ++ lib.optional stdenv.isFreeBSD ''WARN_CFLAGS=""''
+    ++ lib.optional stdenv.isFreeBSD ''WARN_CFLAGS=''
     ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
        [ "krb5_cv_attr_constructor_destructor=yes,yes"
          "ac_cv_func_regcomp=yes"
diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index 432fe6826bd7..7804533654ba 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     remove-references-to -t "$dev" "$bin/bin/jq"
   '';
 
-  doInstallCheck = true;
+  doInstallCheck = !stdenv.isFreeBSD;
   installCheckTarget = "check";
 
   postInstallCheck = ''
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 5aada7c52fd1..794eb940d856 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -40,21 +40,29 @@ in
       curl = hostTools;
     };
 
-    fbworld = derivation (rec {
+    fbworld-base = derivation (rec {
       inherit system;
-      name = "fbworld";
-      pname = "fbworld";
+      name = "fbworld-base";
+      pname = "fbworld-base";
       version = "14.0-CURRENT";
       rev = "d1d7a273707a50d4ad1691b2c4dbf645dfa253ea";
       src = fetchurl {
         url = "https://github.com/freebsd/freebsd-src/archive/${rev}.tar.gz";
         sha256 = "sha256-D7pTkW4DLKqS/HxyERI/oUh+/Qh/5ri5Z3O5RcooUVI=";
       };
-      outputs = ["lib" "out" "corebin" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
       dname = "freebsd-src-${rev}";
       builder = ./world-builder.sh;
+    });
+    fbworld = derivation (rec {
+      inherit system;
+      name = "fbworld";
+      pname = "fbworld";
+      version = "14.0-CURRENT";
+      world = fbworld-base;
+      outputs = ["lib" "out" "outbin" "corebin" "cc" "sh" "zip"];  # misbehaves when bin is named bin?
+      builder = ./world-patcher.sh;
       patchelf = "${patchelf_}/bin/patchelf";
-      #readelf = "${hostTools}/bin/readelf";
+      readelf = "${hostTools}/bin/readelf";
     });
 
     gmake = trivialBuilder rec {
@@ -293,7 +301,6 @@ in
 
         overrides = self: super: ({
           fbworld = prevStage.fbworld;
-          #curl = prevStage.hostTools;
           fetchurl = prevStage.fetchurl;
         });
       };
@@ -305,11 +312,23 @@ in
     stdenv = import ../generic rec {
       name = "stdenv-freebsd-boot-2";
       inherit config;
-      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz  ];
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
       inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
       shell = "${prevStage.bash}/bin/bash";
       cc = import ../../build-support/cc-wrapper ({
         inherit lib;
+        nixSupport = { cc-ldflags = "--allow-shlib-undefined"; };
         name = "stdenv-freebsd-boot-2-cc-wrapper";
         stdenvNoCC = prevStage.stdenv;
         cc = prevStage.fbworld.cc;
@@ -319,7 +338,6 @@ in
         nativeTools = false;
         nativeLibc = false;
         isClang = true;
-        #bintools = prevStage.bintools;
         bintools = import ../../build-support/bintools-wrapper {
           inherit lib;
           stdenvNoCC = prevStage.stdenv;
@@ -333,42 +351,49 @@ in
           gnugrep = prevStage.gnugrep;
         };
       });
-        fetchurlBoot = import ../../build-support/fetchurl {
-          inherit lib;
-          stdenvNoCC = stdenv;
-          curl = prevStage.curl;
-        };
+      fetchurlBoot = import ../../build-support/fetchurl {
+        inherit lib;
+        stdenvNoCC = stdenv;
+        curl = prevStage.curl;
+      };
       overrides = self: super: {
         inherit (prevStage) fbworld bash;
+        gcc = super.gcc.override {
+          nixSupport = { cc-ldflags = "--allow-shlib-undefined"; };
+        };
       };
     };
   })
 
-  #(prevStage: rec {
-  #  inherit config overlays;
+  (prevStage: rec {
+    inherit config overlays;
 
-  #  stdenv = import ../generic rec {
-  #    name = "stdenv-freebsd";
-  #    inherit config;
-  #    initialPath = [ prevStage.fbworld ];
-  #    inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
-  #    shell = prevStage.bash;
-  #    cc = import ../../build-support/cc-wrapper ({
-  #      inherit lib;
-  #      name = "stdenv-freebsd-cc-wrapper";
-  #      stdenvNoCC = prevStage.stdenv;
-  #      cc = prevStage.fbworld;
-  #      libc = prevStage.fbworld;
-  #      coreutils = prevStage.fbworld;
-  #      gnugrep = prevStage.gnugrep;
-  #      nativeTools = false;
-  #      nativeLibc = false;
-  #      isClang = true;
-  #      bintools = prevStage.bintools;
-  #    });
-  #    fetchurlBoot = prevStage.curl;
-  #    overrides = self: super: {
-  #    };
-  #  };
-  #})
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
+      cc = prevStage.gcc;
+      fetchurlBoot = import ../../build-support/fetchurl {
+        inherit lib;
+        stdenvNoCC = stdenv;
+        curl = prevStage.curl;
+      };
+      overrides = self: super: {
+        inherit (prevStage) fbworld bash;
+      };
+    };
+  })
 ]
diff --git a/pkgs/stdenv/freebsd/unpack-source.sh b/pkgs/stdenv/freebsd/unpack-source.sh
new file mode 100644
index 000000000000..7dd03110fb13
--- /dev/null
+++ b/pkgs/stdenv/freebsd/unpack-source.sh
@@ -0,0 +1,41 @@
+unpackCmdHooks+=(_FreeBSDUnpackSource)
+
+_FreeBSDUnpackSource() {
+    local fn="$1"
+    local destination
+
+    if [ -d "$fn" ]; then
+
+        destination="$(stripHash "$fn")"
+
+        if [ -e "$destination" ]; then
+            echo "Cannot copy $fn to $destination: destination already exists!"
+            echo "Did you specify two \"srcs\" with the same \"name\"?"
+            return 1
+        fi
+
+        # We can't preserve hardlinks because they may have been
+        # introduced by store optimization, which might break things
+        # in the build.
+        freebsd-cp -pr -- "$fn" "$destination"
+        chmod -R +w "$destination"
+
+    else
+
+        case "$fn" in
+            *.tar.xz | *.tar.lzma | *.txz)
+                # Don't rely on tar knowing about .xz.
+                xz -d < "$fn" | tar xf - --warning=no-timestamp
+                ;;
+            *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
+                # GNU tar can automatically select the decompression method
+                # (info "(tar) gzip").
+                tar xf "$fn" --warning=no-timestamp
+                ;;
+            *)
+                return 1
+                ;;
+        esac
+
+    fi
+}
diff --git a/pkgs/stdenv/freebsd/world-builder.sh b/pkgs/stdenv/freebsd/world-builder.sh
index e1983ead0fd5..0fed1d517897 100755
--- a/pkgs/stdenv/freebsd/world-builder.sh
+++ b/pkgs/stdenv/freebsd/world-builder.sh
@@ -8,39 +8,3 @@ tar -zxvf $src
 cd $dname
 
 make world DESTDIR=$out -j $NIX_BUILD_CORES -DNO_ROOT
-
-mkdir -p $corebin/bin $lib/lib $cc $sh $zip
-ln -s $out/bin/* $corebin/bin
-ln -s $out/sbin/* $corebin/bin
-ln -s $out/usr/bin/* $corebin/bin
-ln -s $out/usr/sbin/* $corebin/bin
-ln -s $out/lib/* $lib/lib
-ln -s $out/usr/lib/* $lib/lib
-ln -s $out/libexec $lib/libexec
-
-find $out/bin $out/sbin $out/usr/bin $out/usr/sbin -type f | while read FILE; do
-    INTERPRETER="$($patchelf --print-interpreter $FILE 2>/dev/null)"
-    if [ -n "$INTERPRETER" ]; then
-        INTERPRETER="$(echo "$INTERPRETER" | sed -e "s,^/libexec/,$out/libexec/,")"
-        $patchelf --set-interpreter $INTERPRETER --set-rpath $out/lib $FILE
-    fi
-    SHEBANG="$(head -n1 $FILE)"
-    if [ "$(echo "$SHEBANG" | cut -c -2)" = '#!' ]; then
-        TEMP=$(mktemp)
-        SHEBANG='#!'"$(echo "$SHEBANG" | cut -c 3- | sed -e "s,^/bin/,$out/bin/," -e "s,^/usr/bin/,$out/usr/bin/," -e "s,^/sbin/,$out/sbin/," -e "s,^/usr/sbin/,$out/usr/sbin/,")"
-        echo "$SHEBANG" >$TEMP
-        tail +2 $FILE >>$TEMP
-        mv $TEMP $FILE
-        chmod +x $FILE
-    fi
-done
-
-for f in cc clang clang++ ld ld.lld cpp ar; do
-    ln -s $corebin/bin/$f $cc/bin
-done
-for f in sh; do
-    ln -s $corebin/bin/$f $sh/bin
-done
-for f in gzip bzip2 xz gunzip unxz bzip2recover xzcat xzdec xzdiff xzegrep xzfgrep xzgrep xzless; do
-    ln -s $corebin/bin/$f $zip/bin
-done
diff --git a/pkgs/stdenv/freebsd/world-patcher.sh b/pkgs/stdenv/freebsd/world-patcher.sh
index a42c7187d6ea..f3553905dd45 100755
--- a/pkgs/stdenv/freebsd/world-patcher.sh
+++ b/pkgs/stdenv/freebsd/world-patcher.sh
@@ -2,28 +2,36 @@
 
 export PATH=/bin:/sbin:/usr/bin:/usr/sbin
 
-mkdir -p $corebin/bin $etc/etc $lib/lib $lib/libexec $cc/bin $sh/bin $zip/bin
-
-tar -C $world/bin -c . | tar -C $corebin/bin -x
-tar -C $world/sbin -c . | tar -C $corebin/bin -x
-tar -C $world/usr/bin -c . | tar -C $corebin/bin -x
-tar -C $world/usr/sbin -c . | tar -C $corebin/bin -x
-tar -C $world/etc -c . | tar -C $etc/etc -x
-tar -C $world/lib -c . | tar -C $lib/lib -x
-tar -C $world/usr/lib -c . | tar -C $lib/lib -x
-tar -C $world/libexec -c . | tar -C $lib/libexec -x
-
-chmod -R +w $corebin
-find $corebin -type f | while read FILE; do
+mkdir -p $out $outbin
+cp -r $world/* $out
+chmod -R +w $out
+
+# UGHHHHHHHHHHH
+mv $out/bin $outbin/bin
+mv $out/sbin $outbin/sbin
+mkdir $outbin/usr
+mv $out/usr/bin $outbin/usr/bin
+mv $out/usr/sbin $outbin/usr/sbin
+
+mkdir -p $corebin/bin $lib/lib $cc/bin $sh/bin $zip/bin
+ln -sf $outbin/usr/bin/* $corebin/bin
+ln -sf $outbin/usr/sbin/* $corebin/bin
+ln -sf $outbin/bin/* $corebin/bin
+ln -sf $outbin/sbin/* $corebin/bin
+ln -sf $out/lib/* $lib/lib
+ln -sf $out/usr/lib/* $lib/lib
+ln -sf $out/libexec $lib/libexec
+
+find $outbin/bin $outbin/sbin $outbin/usr/bin $outbin/usr/sbin -type f | while read FILE; do
     INTERPRETER="$($patchelf --print-interpreter $FILE 2>/dev/null)"
     if [ -n "$INTERPRETER" ]; then
-        INTERPRETER="$(echo "$INTERPRETER" | sed -e "s,^/libexec/,$lib/libexec/,")"
-        $patchelf --set-interpreter $INTERPRETER --set-rpath $lib/lib $FILE
+        INTERPRETER="$(echo "$INTERPRETER" | sed -e "s,^/libexec/,$out/libexec/,")"
+        $patchelf --set-interpreter $INTERPRETER --set-rpath $out/lib $FILE
     fi
     SHEBANG="$(head -n1 $FILE)"
     if [ "$(echo "$SHEBANG" | cut -c -2)" = '#!' ]; then
         TEMP=$(mktemp)
-        SHEBANG='#!'"$(echo "$SHEBANG" | cut -c 3- | sed -e "s,^/bin/,$corebin/bin/," -e "s,^/usr/bin/,$corebin/bin/," -e "s,^/sbin/,$corebin/bin/," -e "s,^/usr/sbin/,$corebin/bin/,")"
+        SHEBANG='#!'"$(echo "$SHEBANG" | cut -c 3- | sed -e "s,^/bin/,$outbin/bin/," -e "s,^/usr/bin/,$outbin/usr/bin/," -e "s,^/sbin/,$outbin/sbin/," -e "s,^/usr/sbin/,$outbin/usr/sbin/,")"
         echo "$SHEBANG" >$TEMP
         tail +2 $FILE >>$TEMP
         mv $TEMP $FILE
@@ -31,19 +39,18 @@ find $corebin -type f | while read FILE; do
     fi
 done
 
-for f in $(find $lib/lib -lname '../../lib/*'); do
-    LINK="$(readlink $f)"
-    RELINK="${LINK#../../lib/}"
-    rm $f
-    ln -s $RELINK $f
-done
-
 for f in cc clang clang++ ld ld.lld cpp ar; do
-    mv $corebin/bin/$f $cc/bin
+    ln -s $corebin/bin/$f $cc/bin
 done
+
+# sigh
+mkdir -p $outbin/usr/lib $cc/lib
+ln -s $lib/lib/clang $outbin/usr/lib
+ln -s $lib/lib/clang $cc/lib
+
 for f in sh; do
-    mv $corebin/bin/$f $sh/bin
+    ln -s $corebin/bin/$f $sh/bin
 done
 for f in gzip bzip2 xz gunzip unxz bzip2recover xzcat xzdec xzdiff xzegrep xzfgrep xzgrep xzless; do
-    mv $corebin/bin/$f $zip/bin
+    ln -s $corebin/bin/$f $zip/bin
 done
diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
index e2457ad63e13..c696d1cf53a8 100644
--- a/pkgs/tools/misc/expect/default.nix
+++ b/pkgs/tools/misc/expect/default.nix
@@ -9,11 +9,12 @@ tcl.mkTclDerivation rec {
     hash = "sha256-Safag7C92fRtBKBN7sGcd2e7mjI+QMR4H4nK92C5LDQ=";
   };
 
-  patches = [
+  patches = lib.optionals (!stdenv.isFreeBSD) [
     (fetchpatch {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/c05e6aa361a4049eabd8b21eb64a34899ef83fc7/package/expect/0001-enable-cross-compilation.patch";
       hash = "sha256-yyzE0Jjac5qaj7Svn4VpMiAqSNLYrw7VZbtFqgMVncs=";
     })
+  ] ++ [
     (substituteAll {
       src = ./fix-cross-compilation.patch;
       tcl = "${buildPackages.tcl}/bin/tclsh";
@@ -29,6 +30,8 @@ tcl.mkTclDerivation rec {
     })
     # Include `sys/ioctl.h` and `util.h` on Darwin, which are required for `ioctl` and `openpty`.
     ./fix-darwin-clang16.patch
+  ] ++ lib.optionals (stdenv.isFreeBSD) [
+    ./link-unversioned.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/tools/misc/expect/link-unversioned.patch b/pkgs/tools/misc/expect/link-unversioned.patch
new file mode 100644
index 000000000000..a9ef3ea25727
--- /dev/null
+++ b/pkgs/tools/misc/expect/link-unversioned.patch
@@ -0,0 +1,10 @@
+--- a/configure.in	2023-09-02 19:49:23.025990963 -0700
++++ b/configure.in	2023-09-02 23:46:03.955454000 -0700
+@@ -907,6 +907,7 @@
+     else
+         EXP_LIB_FLAG="-lexpect`echo ${EXP_LIB_VERSION} | tr -d .`"
+     fi
++    EXP_LIB_FLAG="-l:libexpect.so.1"
+     EXP_BUILD_LIB_SPEC="-L`pwd` ${EXP_LIB_FLAG}"
+     EXP_LIB_SPEC="-L${libdir} ${EXP_LIB_FLAG}"
+ fi
diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
index e789eeba0539..fc102b8507a9 100644
--- a/pkgs/tools/security/rhash/default.nix
+++ b/pkgs/tools/security/rhash/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-3CW41ULdXoID4cOgrcG2j85tgIJ/sz5hU7A83qpuxf4=";
   };
 
+  patches = [ ./dont-fail-ln.patch ];
+
   nativeBuildInputs = [ which ];
 
   # configure script is not autotools-based, doesn't support these options
diff --git a/pkgs/tools/security/rhash/dont-fail-ln.patch b/pkgs/tools/security/rhash/dont-fail-ln.patch
new file mode 100644
index 000000000000..aa8db7cd822b
--- /dev/null
+++ b/pkgs/tools/security/rhash/dont-fail-ln.patch
@@ -0,0 +1,8 @@
+--- a/librhash/Makefile
++++ b/librhash/Makefile
+@@ -32,1 +32,1 @@
+-	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ)
++	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ) || true
+@@ -180,1 +180,1 @@
+-	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ)
++	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ) || true
