From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] linux work: add libkvm and libdl; detangle freebsd and netbsd
Date: Tue, 12 Sep 2023 18:29:17 +0000
Message-ID: <254801.patch.aba196be5ef9@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/aba196be5ef96c318dcfa4167f92c02e2be5d385
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/freebsd/bmake-minimal.nix | 25 +++++++++++-
 pkgs/os-specific/bsd/freebsd/bmake.nix        |  2 +-
 pkgs/os-specific/bsd/freebsd/boot-install.nix | 34 ++++++++--------
 pkgs/os-specific/bsd/freebsd/compat.nix       | 29 +++++++++++---
 pkgs/os-specific/bsd/freebsd/csu.nix          |  2 +-
 pkgs/os-specific/bsd/freebsd/default.nix      | 40 ++++++++++---------
 .../bsd/freebsd/evdev-proto/default.nix       |  6 +--
 pkgs/os-specific/bsd/freebsd/filter-src.nix   | 13 ++++++
 pkgs/os-specific/bsd/freebsd/include.nix      |  6 +--
 pkgs/os-specific/bsd/freebsd/install.nix      |  4 +-
 pkgs/os-specific/bsd/freebsd/libdl.nix        |  6 +++
 pkgs/os-specific/bsd/freebsd/libelf.nix       | 11 +++++
 pkgs/os-specific/bsd/freebsd/libkvm.nix       |  5 ++-
 pkgs/os-specific/bsd/freebsd/libmd.nix        | 31 ++++++++++++++
 pkgs/os-specific/bsd/freebsd/libnetbsd.nix    |  2 +-
 .../bsd/freebsd/make-derivation.nix           | 22 ++--------
 pkgs/os-specific/bsd/freebsd/mtree.nix        | 14 ++++++-
 .../install-bootstrap-Makefile.patch          | 11 +++++
 .../patches/freebsd14/mtree-Makefile.patch    | 19 +++++++++
 pkgs/os-specific/bsd/freebsd/tsort.nix        |  2 +-
 .../bootstrap-files/bootstrapFiles.nix        |  2 +
 21 files changed, 213 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/filter-src.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libdl.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libelf.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libmd.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd14/install-bootstrap-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch

diff --git a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
index 295e24e2d1bd..0270b704a544 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, ... }:
-mkDerivation rec {
+mkDerivation {
   path = "contrib/bmake";
 
   buildInputs = [];
@@ -14,6 +14,29 @@ mkDerivation rec {
     # make needs this to pick up our sys make files
     export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\""
 
+    # Copied from netbsd. we need to prevent it from trying to adjust the permissions of installed files.
+    #set +e
+    #find $BSDSRCDIR -print0 -name '*.mk' | while IFS= read -r -d "" f; do
+    #  echo $f
+    #  substituteInPlace "$f" \
+    #    --replace '-o ''${DOCOWN}' "" \
+    #    --replace '-g ''${DOCGRP}' "" \
+    #    --replace '-o ''${BINOWN}' "" \
+    #    --replace '-g ''${BINGRP}' "" \
+    #    --replace '-o ''${RUMPBINOWN}' "" \
+    #    --replace '-g ''${RUMPBINGRP}' "" \
+    #    --replace '-o ''${DEBUGOWN}' "" \
+    #    --replace '-g ''${DEBUGGRP}' "" \
+    #    --replace '-o ''${KMODULEOWN}' "" \
+    #    --replace '-g ''${KMODULEGRP}' "" \
+    #    --replace '-o ''${LIBOWN}' "" \
+    #    --replace '-g ''${LIBGRP}' "" \
+    #    --replace '-o ''${MANOWN}' "" \
+    #    --replace '-g ''${MANGRP}' "" \
+    #    --replace '-o ''${NLSOWN}' "" \
+    #    --replace '-g ''${NLSGRP}' ""
+    #done
+    #set -e
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
diff --git a/pkgs/os-specific/bsd/freebsd/bmake.nix b/pkgs/os-specific/bsd/freebsd/bmake.nix
index b1ea8859501b..d752982b0390 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake.nix
@@ -22,7 +22,7 @@ mkDerivation {
     ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "tools/build/mk";
   skipIncludesPhase = true;
   buildInputs = [];
-  nativeBuildInputs = [ bsdSetupHook freebsdSetupHook buildFreebsd.makeMinimal ];
+  nativeBuildInputs = [ bsdSetupHook freebsdSetupHook buildFreebsd.bmakeMinimal ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/os-specific/bsd/freebsd/boot-install.nix b/pkgs/os-specific/bsd/freebsd/boot-install.nix
index 40d77229fa04..d678d00792fb 100644
--- a/pkgs/os-specific/bsd/freebsd/boot-install.nix
+++ b/pkgs/os-specific/bsd/freebsd/boot-install.nix
@@ -1,26 +1,28 @@
-{ install-wrapper, mkDerivation, mtree, buildPackages, buildFreebsd, compatIfNeeded, lib, stdenv, libmd, libnetbsd, ... }:
-let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
-  @out@/bin/xinstall "''${args[@]}"
-''); in mkDerivation {
-  pname = "xinstall-minimal";
+{ install-wrapper, mkDerivation, patchesRoot, buildPackages, buildFreebsd, compatIfNeeded, libmd, ... }:
+let
+  binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''@out@/bin/xinstall "''${args[@]}"'');
+in mkDerivation {
+  pname = "xinstall-bootstrap";
   path = "usr.bin/xinstall";
-  extraPaths = [ mtree.path ];
+  extraPaths = [ "contrib/mtree" "contrib/libc-vis" "lib/libnetbsd" ];
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake??
-    buildPackages.libmd
-    #buildFreebsd.libnetbsd
+    buildFreebsd.bmakeMinimal buildPackages.mandoc buildPackages.groff
   ];
+  patches = [ /${patchesRoot}/install-bootstrap-Makefile.patch ];
+  postPatch = ''
+    ln -s $BSDSRCDIR/contrib/mtree/getid.c $BSDSRCDIR/usr.bin/xinstall/
+    ln -s $BSDSRCDIR/contrib/mtree/mtree.h $BSDSRCDIR/usr.bin/xinstall/
+    ln -s $BSDSRCDIR/contrib/mtree/extern.h $BSDSRCDIR/usr.bin/xinstall/
+  '';
   skipIncludesPhase = true;
-  buildInputs = compatIfNeeded ++ [libmd libnetbsd];  # TODO: WHAT is up with pkgs.libmd and libnetbsd
-  makeFlags = [
-    "STRIP=-s" # flag to install, not command
-    "MK_WERROR=no"
-    "TESTSDIR=${builtins.placeholder "test"}"
-  ] ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "INSTALL=boot-install";
+  buildInputs = compatIfNeeded ++ [libmd];
+  buildPhase = ''
+    make -C $BSDSRCDIR/usr.bin/xinstall STRIP=-s MK_WERROR=no TESTDIR=${builtins.placeholder "test"}
+  '';
   installPhase = ''
     mkdir -p $out/bin
-    cp $BSDSRDIR/usr.bin/xinstall/install $out/bin/xinstall
+    cp $BSDSRCDIR/usr.bin/xinstall/xinstall $out/bin/xinstall
     cp ${binstall} $out/bin/binstall
     chmod +x $out/bin/binstall
     substituteInPlace $out/bin/binstall --subst-var out
diff --git a/pkgs/os-specific/bsd/freebsd/compat.nix b/pkgs/os-specific/bsd/freebsd/compat.nix
index 259aee11e048..c728ac9e8d00 100644
--- a/pkgs/os-specific/bsd/freebsd/compat.nix
+++ b/pkgs/os-specific/bsd/freebsd/compat.nix
@@ -115,8 +115,7 @@ mkDerivation {
 
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal  # TODO uhhhh bmake?
-    buildFreebsd.boot-install
+    buildFreebsd.bmakeMinimal
 
     buildPackages.which
     buildPackages.expat
@@ -128,12 +127,32 @@ mkDerivation {
     "STRIP=-s" # flag to install, not command
     "MK_WERROR=no"
     "HOST_INCLUDE_ROOT=${lib.getDev stdenv.cc.libc}/include"
-    "INSTALL=boot-install"
   ];
 
-  preIncludes = ''
-    mkdir -p $out/{0,1}-include
+  installPhase = ''
+    mkdir -p $out/{0,1}-include $out/lib $out/share/man $out/bin $out/include
     cp --no-preserve=mode -r cross-build/include/common/* $out/0-include
+    echo awawawawawawawawa
+    pwd
+    ls
+    cp libegacy.a $out/lib
+    cp *.3.gz $out/share/man
+    for grp in $(make $makeFlags -V INCSGROUPS); do
+      DIR=$(make $makeFlags -V ''${grp}DIR)
+      mkdir -p $DIR
+      for inc in $(make $makeFlags -V ''$grp); do
+        found=0
+        for makedir in / . $(make $makeFlags -V .PATH); do
+          if [ -e "$makedir/$inc" ]; then
+            found=$(($found+1))
+            cp "$makedir/$inc" $DIR
+          fi
+        done
+        if [ "$found" = "0" ]; then
+          echo "Could not find header $inc during install"
+        fi
+      done
+    done
   '' + lib.optionalString stdenv.hostPlatform.isLinux ''
     cp --no-preserve=mode -r cross-build/include/linux/* $out/1-include
   '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/os-specific/bsd/freebsd/csu.nix b/pkgs/os-specific/bsd/freebsd/csu.nix
index d03ba83660ab..fd1c7e5aa096 100644
--- a/pkgs/os-specific/bsd/freebsd/csu.nix
+++ b/pkgs/os-specific/bsd/freebsd/csu.nix
@@ -8,7 +8,7 @@ mkDerivation {
   ];
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal
+    buildFreebsd.bmakeMinimal
     buildFreebsd.install
 
     buildPackages.flex buildPackages.byacc buildFreebsd.gencat
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index e0d5290294ff..83ad8b36ed0f 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, crossLibcStdenv, lib, newScope, buildPackages, pkgsBuildBuild, pkgsHostHost, makeSetupHook, ... }:
+{ stdenv, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, ... }:
 lib.makeScope newScope (self: with self; {
   inherit stdenv;
   compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
@@ -6,7 +6,6 @@ lib.makeScope newScope (self: with self; {
   # build a self which is parameterized with whatever the targeted version is
   # so e.g. pkgsCross.x86_64-freebsd14.freebsd.buildFreebsd will get you freebsd.packages14
   buildFreebsd = buildPackages.freebsd.overrideScope (_: _: { inherit hostVersion; });
-  #buildFreebsd = self.overrideScope (_: _: { stdenv = buildPackages.stdenv; inherit hostVersion hostArchBsd; });
   packages13 = self.overrideScope (_: _: { hostVersion = "freebsd13"; });
   packages14 = self.overrideScope (_: _: { hostVersion = "freebsd14"; });
 
@@ -28,10 +27,27 @@ lib.makeScope newScope (self: with self; {
   makeSource = callPackage ./source.nix {};
   compatIfNeeded = lib.optional compatIsNeeded compat;
   source = makeSource hostVersion;
+  filterSource = callPackage ./filter-src.nix {};
   mkDerivation = callPackage ./make-derivation.nix {};
+
+  # for cross-compiling or bootstrapping
   compat = callPackage ./compat.nix { stdenv = pkgsHostHost.stdenv; };
+  bmakeMinimal = callPackage ./bmake-minimal.nix {};
+  libmd = callPackage ./libmd.nix {};  # used for both
+  install-wrapper = builtins.readFile ./install-wrapper.sh;
+  xinstallBootstrap = callPackage ./boot-install.nix {};
+  boot-install = buildPackages.writeShellScriptBin "boot-install" (install-wrapper + ''
+    ${xinstallBootstrap}/bin/xinstall "''${args[@]}"
+  '');
+
+  # core c/c++ deps
+  include = callPackage ./include.nix {};
+  csu = callPackage ./csu.nix {};
+  libc = callPackage ./libc.nix {};
+  libcxx = callPackage ./libcxx.nix {};
+  libcxxrt = callPackage ./libcxxrt.nix {};
+
   bmake = callPackage ./bmake.nix {};
-  makeMinimal = callPackage ./bmake-minimal.nix {};
   install = callPackage ./install.nix {};
   mtree = callPackage ./mtree.nix {};
   mknod = callPackage ./mknod.nix {};
@@ -40,21 +56,9 @@ lib.makeScope newScope (self: with self; {
   lorder = callPackage ./lorder.nix {};
   rpcgen = callPackage ./rpcgen.nix {};
   gencat = callPackage ./gencat.nix {};
-  libmd = callPackage ../../../development/libraries/libmd {};
   cp = callPackage ./cp.nix {};
-  utils = callPackage ./utils.nix ee;
+  utils = callPackage ./utils.nix {};
   libkvm = callPackage ./libkvm.nix {};
-
-  include = callPackage ./include.nix {};
-  csu = callPackage ./csu.nix {};
-  libc = callPackage ./libc.nix {};
-  libcxx = callPackage ./libcxx.nix {};
-  libcxxrt = callPackage ./libcxxrt.nix {};
-
-  # Wrap NetBSD's install
-  install-wrapper = builtins.readFile ./install-wrapper.sh;
-  #boot-install = buildPackages.writeShellScriptBin "boot-install" (install-wrapper + ''
-  #  ${buildPackages.netbsd.install}/bin/xinstall "''${args[@]}"
-  #'');
-  boot-install = callPackage ./boot-install.nix {};
+  libdl = callPackage ./libdl.nix {};
+  libelf = callPackage ./libelf.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix b/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix
index b6dab0d8bdfc..3513adfa3889 100644
--- a/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/evdev-proto/default.nix
@@ -10,11 +10,11 @@ stdenv.mkDerivation {
 
   useTempPrefix = true;
 
-  nativeBuildInputs = [ freebsd.makeMinimal ];
+  nativeBuildInputs = [ freebsd.bmakeMinimal ];
 
-  ARCH = freebsd.makeMinimal.MACHINE_ARCH;
+  ARCH = freebsd.bmakeMinimal.MACHINE_ARCH;
   OPSYS = "FreeBSD";
-  _OSRELEASE = "${lib.versions.majorMinor freebsd.makeMinimal.version}-RELEASE";
+  _OSRELEASE = "${lib.versions.majorMinor freebsd.bmakeMinimal.version}-RELEASE";
 
   AWK = "awk";
   CHMOD = "chmod";
diff --git a/pkgs/os-specific/bsd/freebsd/filter-src.nix b/pkgs/os-specific/bsd/freebsd/filter-src.nix
new file mode 100644
index 000000000000..a207c732ee7f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/filter-src.nix
@@ -0,0 +1,13 @@
+{lib, runCommand, pkgsBuildBuild, source, ...}: {pname, path, extraPaths ? []}: runCommand "${pname}-filtered-src" {
+  nativeBuildInputs = [ (pkgsBuildBuild.rsync.override { enableZstd = false; enableXXHash = false; }) ];
+} ''
+  for p in ${lib.concatStringsSep " " ([ path ] ++ extraPaths)}; do
+    set -x
+    path="$out/$p"
+    mkdir -p "$(dirname "$path")"
+    src_path="${source}/$p"
+    if [[ -d "$src_path" ]]; then src_path+=/; fi
+    rsync --chmod="+w" -r "$src_path" "$path"
+    set +x
+  done
+''
diff --git a/pkgs/os-specific/bsd/freebsd/include.nix b/pkgs/os-specific/bsd/freebsd/include.nix
index b9540c7d6cc0..d5f188f1d485 100644
--- a/pkgs/os-specific/bsd/freebsd/include.nix
+++ b/pkgs/os-specific/bsd/freebsd/include.nix
@@ -12,13 +12,13 @@ mkDerivation {
 
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal
+    buildFreebsd.bmakeMinimal
     buildFreebsd.install
     buildPackages.mandoc buildPackages.groff /*nbperf*/ buildFreebsd.rpcgen
 
     # HACK use NetBSD's for now
-    #buildPackages.netbsd.mtree
-    mtree
+    buildPackages.netbsd.mtree
+    #mtree
   ];
 
   patches = [
diff --git a/pkgs/os-specific/bsd/freebsd/install.nix b/pkgs/os-specific/bsd/freebsd/install.nix
index db19ccac5b61..08f8a1c4d5b3 100644
--- a/pkgs/os-specific/bsd/freebsd/install.nix
+++ b/pkgs/os-specific/bsd/freebsd/install.nix
@@ -6,7 +6,7 @@ let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
   extraPaths = [ mtree.path ];
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake??
+    buildFreebsd.bmakeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake??
     (if stdenv.hostPlatform == stdenv.buildPlatform
      then buildFreebsd.boot-install
      else buildFreebsd.install)
@@ -14,7 +14,7 @@ let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
     buildFreebsd.libnetbsd
   ];
   skipIncludesPhase = true;
-  buildInputs = compatIfNeeded ++ [libmd libnetbsd];  # TODO: WHAT is up with pkgs.libmd and libnetbsd
+  buildInputs = compatIfNeeded ++ [libmd libnetbsd];
   makeFlags = [
     "STRIP=-s" # flag to install, not command
     "MK_WERROR=no"
diff --git a/pkgs/os-specific/bsd/freebsd/libdl.nix b/pkgs/os-specific/bsd/freebsd/libdl.nix
new file mode 100644
index 000000000000..10087b26b91b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libdl.nix
@@ -0,0 +1,6 @@
+{ mkDerivation, libc, ...}:
+mkDerivation {
+  path = "lib/libdl";
+  extraPaths = ["lib/libc" "libexec/rtld-elf"];
+  buildInputs = [libc];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libelf.nix b/pkgs/os-specific/bsd/freebsd/libelf.nix
new file mode 100644
index 000000000000..987db4af0eb5
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libelf.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, libc, bsdSetupHook, freebsdSetupHook, bmakeMinimal, buildFreebsd, buildPackages, ...}:
+mkDerivation {
+  path = "lib/libelf";
+  extraPaths = ["lib/libc" "contrib/elftoolchain" "sys/sys/elf32.h" "sys/sys/elf64.h" "sys/sys/elf_common.h"];
+  buildInputs = [libc];
+  nativeBuildInputs = [
+    bsdSetupHook freebsdSetupHook
+    buildFreebsd.bmakeMinimal  # TODO bmake??
+    buildFreebsd.install buildPackages.m4
+  ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libkvm.nix b/pkgs/os-specific/bsd/freebsd/libkvm.nix
index db195df18cc2..ab9a00499acd 100644
--- a/pkgs/os-specific/bsd/freebsd/libkvm.nix
+++ b/pkgs/os-specific/bsd/freebsd/libkvm.nix
@@ -1,4 +1,7 @@
-{ mkDerivation, ...}:
+{ mkDerivation, libc, libelf, ...}:
 mkDerivation {
   path = "lib/libkvm";
+  extraPaths = ["sys"];
+  buildInputs = [libc libelf];
+  MK_TESTS = "no";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libmd.nix b/pkgs/os-specific/bsd/freebsd/libmd.nix
new file mode 100644
index 000000000000..914fc43de382
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libmd.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, mkDerivation, bmakeMinimal, freebsdSetupHook, bsdSetupHook, ...}:
+mkDerivation {
+  path = "lib/libmd";
+  extraPaths = ["sys/sys/md5.h" "sys/crypto/sha2" "sys/crypto/skein"];
+  nativeBuildInputs = [bmakeMinimal bsdSetupHook freebsdSetupHook];
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "RELDIR=."
+  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+
+  preBuild = ''
+    mkdir sys
+  '';
+
+  installPhase = ''
+    # libmd is used by install. do it yourself!
+    mkdir -p $out/include $out/lib $man/share/man
+    cp libmd.a $out/lib/libmd.a
+    for f in $(make $makeFlags -V INCS); do
+      if [ -e "$f" ]; then cp "$f" "$out/include/$f"; fi
+      if [ -e "$BSDSRCDIR/sys/crypto/sha2/$f" ]; then cp "$BSDSRCDIR/sys/crypto/sha2/$f" "$out/include/$f"; fi
+      if [ -e "$BSDSRCDIR/sys/crypto/skein/$f" ]; then cp "$BSDSRCDIR/sys/crypto/skein/$f" "$out/include/$f"; fi
+    done
+    for f in $(make $makeFlags -V MAN); do
+      cp "$f" "$man/share/man/$f"
+    done
+  '';
+
+  outputs = ["out" "man"];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libnetbsd.nix b/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
index 8d2c2be1ddc2..1bd3f535468b 100644
--- a/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
+++ b/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
@@ -3,7 +3,7 @@ mkDerivation {
   path = "lib/libnetbsd";
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake???
+    buildFreebsd.bmakeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake???
     (if stdenv.hostPlatform == stdenv.buildPlatform
      then buildFreebsd.boot-install
      else buildFreebsd.install)
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index 18799e514897..a5118a15cc39 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -1,4 +1,4 @@
-{ lib, crossLibcStdenv, stdenv, hostVersion, runCommand, source, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, pkgsBuildBuild, overrideCC, ... }:
+{ lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource, overrideCC, ... }:
 lib.makeOverridable (attrs: let
   #crossLibcStdenv' = crossLibcStdenv // {
   #  cc = crossLibcStdenv.cc.override {
@@ -11,28 +11,14 @@ lib.makeOverridable (attrs: let
 in stdenv'.mkDerivation (rec {
   pname = "${attrs.pname or (baseNameOf attrs.path)}";
   version = hostVersion;
-  src = runCommand "${pname}-filtered-src" {
-    nativeBuildInputs = [ (pkgsBuildBuild.rsync.override { enableZstd = false; enableXXHash = false; }) ];
-  } ''
-    for p in ${lib.concatStringsSep " " ([ attrs.path ] ++ attrs.extraPaths or [])}; do
-      set -x
-      path="$out/$p"
-      mkdir -p "$(dirname "$path")"
-      src_path="${source}/$p"
-      if [[ -d "$src_path" ]]; then src_path+=/; fi
-      rsync --chmod="+w" -r "$src_path" "$path"
-      set +x
-    done
-  '';
-
-  extraPaths = [ ];
+  src = filterSource { inherit pname; inherit (attrs) path; extraPaths = attrs.extraPaths or []; };
 
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal  # TODO bmake??
+    buildFreebsd.bmakeMinimal  # TODO bmake??
     buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
   ];
-  buildInputs = compatIfNeeded;  # TODO ?????
+  buildInputs = compatIfNeeded;
 
   HOST_SH = stdenv'.shell;
 
diff --git a/pkgs/os-specific/bsd/freebsd/mtree.nix b/pkgs/os-specific/bsd/freebsd/mtree.nix
index e4b3c1e5d1c6..d31697ccac63 100644
--- a/pkgs/os-specific/bsd/freebsd/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/mtree.nix
@@ -1,5 +1,15 @@
-{ mkDerivation, mknod, ... }:
+{ mkDerivation, patchesRoot, libnetbsd, hostArchBsd, ... }:
 mkDerivation {
   path = "contrib/mtree";
-  extraPaths = [ mknod.path ];
+  extraPaths = [ "contrib/mknod" "sbin/mknod" "sys" "include" "lib/libnetbsd" "lib/libutil" "lib/libmd" ];
+  #buildInputs = [libnetbsd];
+
+  patches = [ /${patchesRoot}/mtree-Makefile.patch ];
+
+  postPatch = ''
+    ln -s $BSDSRCDIR/contrib/mknod/*.c $BSDSRCDIR/contrib/mknod/*.h $BSDSRCDIR/contrib/mtree
+    ln -s $BSDSRCDIR/sys/${hostArchBsd}/include $BSDSRCDIR/sys/machine
+    ln -s $BSDSRCDIR/sys/x86/include/*.h $BSDSRCDIR/sys/x86   # uhhhhhhhh
+  '';
+  NIX_DEBUG=1;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/install-bootstrap-Makefile.patch
new file mode 100644
index 000000000000..d28105544582
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/install-bootstrap-Makefile.patch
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
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch
new file mode 100644
index 000000000000..5a29570b41a8
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch
@@ -0,0 +1,19 @@
+--- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
++++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
+@@ -10,11 +10,13 @@
+ SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
+        verify.c getid.c pack_dev.c only.c
+ .if (${HOSTPROG:U} == "")
+-DPADD+= ${LIBUTIL}
+-LDADD+= -lutil
++LIBADD+= ${LIBUTIL}
++#LIBADD+= -lutil
+ .endif
+
+ CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
++CPPFLAGS+=	-I${BSDSRCDIR}/sys -I${BSDSRCDIR}/include -I${BSDSRCDIR}/sys/sys -I${BSDSRCDIR}/lib/libnetbsd -I${BSDSRCDIR}/lib/libutil -I${BSDSRCDIR}/lib/libmd -I${BSDSRCDIR}/sys/crypto/sha2
++CFLAGS+=	-I${BSDSRCDIR}/sys -I${BSDSRCDIR}/include -I${BSDSRCDIR}/sys/sys -I${BSDSRCDIR}/lib/libnetbsd -I${BSDSRCDIR}/lib/libutil -I${BSDSRCDIR}/lib/libmd -I${BSDSRCDIR}/sys/crypto/sha2
+ .PATH:		${NETBSDSRCDIR}/sbin/mknod
+
+ .include <bsd.prog.mk>
+
diff --git a/pkgs/os-specific/bsd/freebsd/tsort.nix b/pkgs/os-specific/bsd/freebsd/tsort.nix
index e957bb00b062..5c6a84f4c87b 100644
--- a/pkgs/os-specific/bsd/freebsd/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/tsort.nix
@@ -9,7 +9,7 @@ mkDerivation {
   ];
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.makeMinimal buildFreebsd.install buildPackages.mandoc buildPackages.groff  # TODO bmake???
+    buildFreebsd.bmakeMinimal buildFreebsd.install buildPackages.mandoc buildPackages.groff  # TODO bmake???
   ];
   outputs = [ "out" ] ++ lib.optionals (hostVersion == "freebsd14") [ "test" ];
 }
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index ab5834b4c7dc..488c69f5b971 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -30,6 +30,8 @@ in
 
     # dynamic libraries
     freebsd.libc
+    freebsd.libkvm
+    freebsd.libdl
     #freebsd.libcxx
     #freebsd.libcxxrt
     libcxxrt
