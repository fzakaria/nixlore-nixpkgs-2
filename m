From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] FreeBSD 14 (alpha) can cross-compile
Date: Tue, 12 Sep 2023 18:29:05 +0000
Message-ID: <254801.patch.4eff8bc06987@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/4eff8bc069875baadc7a01499976c9e62bc1c072
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                      |   1 +
 .../bintools-wrapper/default.nix              |   3 +-
 .../os-specific/bsd/freebsd/bmake-minimal.nix |   2 +-
 pkgs/os-specific/bsd/freebsd/bmake.nix        |  42 +++++-
 pkgs/os-specific/bsd/freebsd/compat.nix       |  24 +++-
 pkgs/os-specific/bsd/freebsd/csu.nix          |  19 +++
 pkgs/os-specific/bsd/freebsd/default.nix      |  45 +++---
 pkgs/os-specific/bsd/freebsd/gencat.nix       |   4 +
 pkgs/os-specific/bsd/freebsd/include.nix      |  51 +++++++
 pkgs/os-specific/bsd/freebsd/install.nix      |  19 +--
 pkgs/os-specific/bsd/freebsd/libc.nix         | 136 ++++++++++++++++++
 pkgs/os-specific/bsd/freebsd/libnetbsd.nix    |  13 +-
 pkgs/os-specific/bsd/freebsd/lorder.nix       |   4 +-
 .../bsd/freebsd/make-derivation.nix           |  23 +--
 pkgs/os-specific/bsd/freebsd/mknod.nix        |   2 +-
 pkgs/os-specific/bsd/freebsd/mtree.nix        |   2 +-
 pkgs/os-specific/bsd/freebsd/rpcgen.nix       |  21 +++
 pkgs/os-specific/bsd/freebsd/source.nix       |   2 +-
 pkgs/os-specific/bsd/freebsd/tsort.nix        |   8 +-
 pkgs/top-level/all-packages.nix               |   4 +-
 20 files changed, 361 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/csu.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/gencat.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/include.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libc.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/rpcgen.nix

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index e703fef6baba..eb2a22f5a965 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -328,6 +328,7 @@ rec {
   };
   x86_64-freebsd14 = {
     config = "x86_64-unknown-freebsd14";
+    useLLVM = true;
   };
 
   x86_64-netbsd = {
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 93b3eba72e00..fd2851478f27 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -23,7 +23,7 @@
   else
     lib.getLib libc
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
-, propagateDoc ? bintools != null && bintools ? man
+, propagateDoc ? bintools != null && bintools ? "man"
 , extraPackages ? [], extraBuildCommands ? ""
 , isGNU ? bintools.isGNU or false
 , isLLVM ? bintools.isLLVM or false
@@ -61,6 +61,7 @@
 
 with lib;
 
+assert propagateDoc -> bintools ? "man";
 assert nativeTools -> !propagateDoc && nativePrefix != "";
 assert !nativeTools ->
   bintools != null && coreutils != null && gnugrep != null;
diff --git a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
index e6942edc1a11..e7312c5275d6 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook }:
+{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, ... }:
 mkDerivation rec {
   path = "contrib/bmake";
 
diff --git a/pkgs/os-specific/bsd/freebsd/bmake.nix b/pkgs/os-specific/bsd/freebsd/bmake.nix
index faf83f3b7ad0..36eb4af05817 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, mkDerivation }:
+{ stdenv, lib, mkDerivation, bsdSetupHook, freebsdSetupHook, buildFreebsd, ... }:
 mkDerivation {
   path = "contrib/bmake";
   version = "9.2";
@@ -6,15 +6,47 @@ mkDerivation {
     # make needs this to pick up our sys make files
     export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\" -D_GNU_SOURCE"
 
-    sed -e '/unexport-env/d' -e '/opt-keep-going/d' -i contrib/bmake/unit-tests/Makefile
+    sed -e '/\tunexport-env/d' -e '/opt-keep-going/d' -i contrib/bmake/unit-tests/Makefile
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
       --replace '-Wl,--warn-shared-textrel' ""
   '';
-  postInstall = ''
-    make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
-  '';
+  #postInstall = ''
+  #  make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
+  #'';
   extraPaths = [ "share/mk" "sys/conf/newvers.sh" "sys/sys/param.h" ]
     ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "tools/build/mk";
+  skipIncludesPhase = true;
+  buildInputs = [];
+  nativeBuildInputs = [ bsdSetupHook freebsdSetupHook buildFreebsd.makeMinimal ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D bmake "$out/bin/bmake"
+    ln -s "$out/bin/bmake" "$out/bin/make"
+    mkdir -p "$out/share"
+    cp -r "$BSDSRCDIR/share/mk" "$out/share/mk"
+    find "$out/share/mk" -type f -print0 |
+      while IFS= read -r -d "" f; do
+        substituteInPlace "$f" --replace 'usr/' ""
+      done
+    substituteInPlace "$out/share/mk/bsd.symver.mk" \
+      --replace '/share/mk' "$out/share/mk"
+
+    runHook postInstall
+  '';
+
+  #postInstall = lib.optionalString (!stdenv.targetPlatform.isFreeBSD) ''
+  #  boot_mk="$BSDSRCDIR/tools/build/mk"
+  #  cp "$boot_mk"/Makefile.boot* "$out/share/mk"
+  #  replaced_mk="$out/share/mk.orig"
+  #  mkdir "$replaced_mk"
+  #  mv "$out"/share/mk/bsd.{lib,prog}.mk "$replaced_mk"
+  #  for m in bsd.{lib,prog}.mk; do
+  #    cp "$boot_mk/$m" "$out/share/mk"
+  #    substituteInPlace "$out/share/mk/$m" --replace '../../../share/mk' '../mk.orig'
+  #  done
+  #'';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/compat.nix b/pkgs/os-specific/bsd/freebsd/compat.nix
index 7676beff85ff..259aee11e048 100644
--- a/pkgs/os-specific/bsd/freebsd/compat.nix
+++ b/pkgs/os-specific/bsd/freebsd/compat.nix
@@ -1,4 +1,5 @@
-{ mkDerivation, stdenv, lib, hostArchBsd, buildPackages, pkgs, patchesRoot, hostVersion }:
+{ mkDerivation, stdenv, lib, hostArchBsd, buildPackages, buildFreebsd, pkgs, patchesRoot, hostVersion, ... }:
+assert stdenv.hostPlatform == stdenv.targetPlatform;
 mkDerivation {
   pname = "compat";
   path = "tools/build";
@@ -67,6 +68,12 @@ mkDerivation {
     "sys/sys/font.h"
     "sys/sys/consio.h"
     "sys/sys/fnv_hash.h"
+    #"sys/sys/cdefs.h"
+    #"sys/sys/param.h"
+    "sys/sys/_null.h"
+    #"sys/sys/types.h"
+    "sys/sys/_pthreadtypes.h"
+    "sys/sys/_stdint.h"
 
     "sys/crypto/chacha20/_chacha.h"
     "sys/crypto/chacha20/chacha.h"
@@ -79,6 +86,7 @@ mkDerivation {
 
     "lib/libcapsicum"
     "lib/libcasper"
+    "lib/libmd"
   ];
 
   patches = [
@@ -105,14 +113,16 @@ mkDerivation {
     rm ''${!outputDev}/0-include/libelf.h
   '';
 
-  nativeBuildInputs = with buildPackages.freebsd; [
-    buildPackages.bsdSetupHook freebsdSetupHook
-    makeMinimal
-    boot-install
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal  # TODO uhhhh bmake?
+    buildFreebsd.boot-install
 
-    pkgs.which
+    buildPackages.which
+    buildPackages.expat
+    buildPackages.zlib
   ];
-  buildInputs = with pkgs; [ expat zlib ];
+  buildInputs = [];
 
   makeFlags = [
     "STRIP=-s" # flag to install, not command
diff --git a/pkgs/os-specific/bsd/freebsd/csu.nix b/pkgs/os-specific/bsd/freebsd/csu.nix
new file mode 100644
index 000000000000..d03ba83660ab
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/csu.nix
@@ -0,0 +1,19 @@
+{ mkDerivation, buildPackages, buildFreebsd, include, lib, ... }:
+mkDerivation {
+  isStatic = true;
+  path = "lib/csu";
+  extraPaths = [
+    "lib/Makefile.inc"
+    "lib/libc/include/libc_private.h"
+  ];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal
+    buildFreebsd.install
+
+    buildPackages.flex buildPackages.byacc buildFreebsd.gencat
+  ];
+  buildInputs = [ include ];
+  MK_TESTS = "no";
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 6352f4dddd23..75e2b88159ca 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,8 +1,14 @@
-{ stdenv, lib, newScope, buildPackages, pkgs, makeSetupHook }:
+{ stdenv, crossLibcStdenv, lib, newScope, buildPackages, pkgsBuildBuild, pkgsHostHost, makeSetupHook, ... }:
+let ee = { inherit crossLibcStdenv buildPackages pkgsBuildBuild; };
+    buildPackages' = buildPackages;
+in
 lib.makeScope newScope (self: with self; {
-  # build a buildPackages which has this freebsd scope parameterized with whatever the targeted version is
-  # so e.g. pkgsCross.x86_64-freebsd14.freebsd.buildPackages.freebsd will get you freebsd.packages14
-  buildPackages = buildPackages // { freebsd = buildPackages.freebsd.overrideScope (_: _: { inherit hostVersion; }); };
+  inherit stdenv ee;
+  compatIsNeeded = !stdenv.hostPlatform.isFreeBSD;
+
+  # build a self which is parameterized with whatever the targeted version is
+  # so e.g. pkgsCross.x86_64-freebsd14.freebsd.buildFreebsd will get you freebsd.packages14
+  buildFreebsd = self.overrideScope (_: _: { stdenv = pkgsBuildBuild.stdenv; ee = { buildPackages = buildPackages'; }; compatIsNeeded = !buildPackages'.stdenv.buildPlatform.isFreeBSD; });
   packages13 = self.overrideScope (_: _: { hostVersion = "freebsd13"; });
   packages14 = self.overrideScope (_: _: { hostVersion = "freebsd14"; });
 
@@ -21,19 +27,26 @@ lib.makeScope newScope (self: with self; {
     name = "freebsd-setup-hook";
   } ./setup-hook.sh;
 
-  makeSource = callPackage ./source.nix {};
-  compatIfNeeded = lib.optional (!stdenv.hostPlatform.isFreeBSD) compat;
+  makeSource = callPackage ./source.nix ee;
+  compatIfNeeded = lib.optional compatIsNeeded compat;
   source = makeSource hostVersion;
-  mkDerivation = callPackage ./make-derivation.nix {};
-  compat = callPackage ./compat.nix { inherit pkgs; };
-  bmake = callPackage ./bmake.nix {};
-  makeMinimal = callPackage ./bmake-minimal.nix {};
-  install = callPackage ./install.nix {};
-  mtree = callPackage ./mtree.nix {};
-  mknod = callPackage ./mknod.nix {};
-  libnetbsd = callPackage ./libnetbsd.nix {};
-  tsort = callPackage ./tsort.nix {};
-  lorder = callPackage ./lorder.nix {};
+  mkDerivation = callPackage ./make-derivation.nix ee;
+  compat = callPackage ./compat.nix ee // { stdenv = pkgsHostHost.stdenv; };
+  bmake = callPackage ./bmake.nix ee;
+  makeMinimal = callPackage ./bmake-minimal.nix ee;
+  install = callPackage ./install.nix ee;
+  mtree = callPackage ./mtree.nix ee;
+  mknod = callPackage ./mknod.nix ee;
+  libnetbsd = callPackage ./libnetbsd.nix ee;
+  tsort = callPackage ./tsort.nix ee;
+  lorder = callPackage ./lorder.nix ee;
+  rpcgen = callPackage ./rpcgen.nix ee;
+  gencat = callPackage ./gencat.nix ee;
+  libmd = callPackage ../../../development/libraries/libmd { };
+
+  include = callPackage ./include.nix ee;
+  csu = callPackage ./csu.nix ee;
+  libc = callPackage ./libc.nix ee;
 
   # Wrap NetBSD's install
   install-wrapper = builtins.readFile ./install-wrapper.sh;
diff --git a/pkgs/os-specific/bsd/freebsd/gencat.nix b/pkgs/os-specific/bsd/freebsd/gencat.nix
new file mode 100644
index 000000000000..4301a46f5304
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/gencat.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "usr.bin/gencat";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/include.nix b/pkgs/os-specific/bsd/freebsd/include.nix
new file mode 100644
index 000000000000..7d355af34ef6
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/include.nix
@@ -0,0 +1,51 @@
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, pkgsBuildBuild, ... }:
+mkDerivation {
+  isStatic = true;
+  inherit hostVersion;
+  path = "include";
+
+  extraPaths = [
+    "contrib/libc-vis"
+    "etc/mtree/BSD.include.dist"
+    "sys"
+  ];
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal
+    buildFreebsd.install
+    buildPackages.mandoc buildPackages.groff pkgsBuildBuild.rsync /*nbperf*/ buildFreebsd.rpcgen
+
+    # HACK use NetBSD's for now
+    buildPackages.netbsd.mtree
+  ];
+
+  patches = [
+    ./no-perms-BSD.include.dist.patch
+  ];
+
+  # The makefiles define INCSDIR per subdirectory, so we have to set
+  # something else on the command line so those definitions aren't
+  # overridden.
+  postPatch = ''
+    find "$BSDSRCDIR" -name Makefile -exec \
+      sed -i -E \
+        -e 's_/usr/include_''${INCSDIR0}_' \
+        {} \;
+  '';
+
+  makeFlags = [
+    "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp"
+  ];
+
+  # multiple header dirs, see above
+  postConfigure = ''
+    makeFlags=''${makeFlags/INCSDIR/INCSDIR0}
+  '';
+
+  headersOnly = true;
+
+  MK_HESIOD = "yes";
+
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/install.nix b/pkgs/os-specific/bsd/freebsd/install.nix
index 135742514f21..98d601827b52 100644
--- a/pkgs/os-specific/bsd/freebsd/install.nix
+++ b/pkgs/os-specific/bsd/freebsd/install.nix
@@ -1,18 +1,20 @@
-{ pkgs, install-wrapper, mkDerivation, mtree, buildPackages, compatIfNeeded, lib, stdenv, libnetbsd }:
-let binstall = pkgs.writeShellScript "binstall" (install-wrapper + ''
+{ install-wrapper, mkDerivation, mtree, buildPackages, buildFreebsd, compatIfNeeded, lib, stdenv, libmd, libnetbsd, ... }:
+let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
   @out@/bin/xinstall "''${args[@]}"
 ''); in mkDerivation {
   path = "usr.bin/xinstall";
   extraPaths = [ mtree.path ];
-  nativeBuildInputs = with buildPackages.freebsd; [
-    pkgs.bsdSetupHook freebsdSetupHook
-    makeMinimal pkgs.mandoc pkgs.groff
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake??
     (if stdenv.hostPlatform == stdenv.buildPlatform
-     then boot-install
-     else install)
+     then buildFreebsd.boot-install
+     else buildFreebsd.install)
+    buildPackages.libmd
+    buildFreebsd.libnetbsd
   ];
   skipIncludesPhase = true;
-  buildInputs = compatIfNeeded ++ [ pkgs.libmd libnetbsd ];
+  buildInputs = compatIfNeeded ++ [libmd libnetbsd];  # TODO: WHAT is up with pkgs.libmd and libnetbsd
   makeFlags = [
     "STRIP=-s" # flag to install, not command
     "MK_WERROR=no"
@@ -25,4 +27,5 @@ let binstall = pkgs.writeShellScript "binstall" (install-wrapper + ''
     ln -s ./binstall $out/bin/install
   '';
   outputs = [ "out" "man" "test" ];
+  NIX_DEBUG=1;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
new file mode 100644
index 000000000000..21da49299fb5
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -0,0 +1,136 @@
+{ mkDerivation, csu, include, buildPackages, buildFreebsd, lib, hostVersion, ... }:
+mkDerivation rec {
+  isStatic = true;
+  pname = "libc";
+  path = "lib/libc";
+  extraPaths = [
+    "etc/group"
+    "etc/master.passwd"
+    "etc/shells"
+    "lib/libmd"
+    "lib/libutil"
+    "lib/msun"
+    "sys/kern"
+    "sys/libkern"
+    "sys/sys"
+    "sys/crypto/chacha20"
+    "include/rpcsvc"
+    "contrib/jemalloc"
+    "contrib/gdtoa"
+    "contrib/libc-pwcache"
+    "contrib/libc-vis"
+  ] ++ lib.optionals (hostVersion == "freebsd13") [
+    "contrib/tzcode/stdtime"
+  ] ++ lib.optionals (hostVersion == "freebsd14") [
+    "contrib/tzcode"
+  ] ++ [
+
+    # libthr
+    "lib/libthr"
+    "lib/libthread_db"
+    "libexec/rtld-elf"
+
+    # librpcsvc
+    "lib/librpcsvc"
+
+    # librt
+    "lib/librt"
+
+    # libcrypt
+    "lib/libcrypt"
+    "lib/libmd"
+    "sys/crypto/sha2"
+  ];
+
+  patches = [
+    # Hack around broken propogating MAKEFLAGS to submake, just inline logic
+    ./libc-msun-arch-subdir.patch
+
+    # Don't force -lcompiler-rt, we don't actually call it that
+    ./libc-no-force--lcompiler-rt.patch
+
+    # Fix extra include dir to get rpcsvc headers.
+    ./librpcsvc-include-subdir.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace $COMPONENT_PATH/Makefile --replace '.include <src.opts.mk>' ""
+  '';
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmake
+    buildFreebsd.install
+
+    buildPackages.flex buildPackages.byacc buildFreebsd.gencat buildFreebsd.rpcgen
+  ];
+  buildInputs = [ include csu ];
+  env.NIX_CFLAGS_COMPILE = "-B${csu}/lib";
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    # lib/libc/gen/getgrent.c has sketchy cast from `void *` to enum
+    "MK_WERROR=no"
+  ];
+
+  MK_SYMVER = "yes";
+  MK_SSP = "yes";
+  MK_NLS = "yes";
+  MK_ICONV = "no"; # TODO make srctop
+  MK_NS_CACHING = "yes";
+  MK_INET6_SUPPORT = "yes";
+  MK_HESIOD = "yes";
+  MK_NIS = "yes";
+  MK_HYPERV = "yes";
+  MK_FP_LIBC = "yes";
+
+  MK_TCSH = "no";
+  MK_MALLOC_PRODUCTION = "yes";
+
+  MK_TESTS = "no";
+  MACHINE_ABI = "";
+  MK_DETECT_TZ_CHANGES = "no";
+  MK_MACHDEP_OPTIMIZATIONS = "yes";
+  MK_ASAN = "no";
+  MK_UBSAN = "no";
+
+  postInstall = ''
+    pushd ${include}
+    find . -type d -exec mkdir -p $out/\{} \;
+    find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
+    popd
+
+    pushd ${csu}
+    find . -type d -exec mkdir -p $out/\{} \;
+    find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
+    popd
+
+    sed -i -e 's| [^ ]*/libc_nonshared.a||' $out/lib/libc.so
+
+    $CC -nodefaultlibs -lgcc -shared -o $out/lib/libgcc_s.so
+
+    NIX_CFLAGS_COMPILE+=" -B$out/lib"
+    NIX_CFLAGS_COMPILE+=" -I$out/include"
+    NIX_LDFLAGS+=" -L$out/lib"
+
+    make -C $BSDSRCDIR/lib/libthr $makeFlags
+    make -C $BSDSRCDIR/lib/libthr $makeFlags install
+
+    make -C $BSDSRCDIR/lib/msun $makeFlags
+    make -C $BSDSRCDIR/lib/msun $makeFlags install
+
+    make -C $BSDSRCDIR/lib/librpcsvc $makeFlags
+    make -C $BSDSRCDIR/lib/librpcsvc $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libutil $makeFlags
+    make -C $BSDSRCDIR/lib/libutil $makeFlags install
+
+    make -C $BSDSRCDIR/lib/librt $makeFlags
+    make -C $BSDSRCDIR/lib/librt $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libcrypt $makeFlags
+    make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
+  '';
+
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libnetbsd.nix b/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
index 3445d4e79b35..8d2c2be1ddc2 100644
--- a/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
+++ b/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
@@ -1,12 +1,12 @@
-{ mkDerivation, buildPackages, stdenv, lib, compatIfNeeded, pkgs }:
+{ mkDerivation, buildPackages, buildFreebsd, stdenv, lib, ... }:
 mkDerivation {
   path = "lib/libnetbsd";
-  nativeBuildInputs = with buildPackages.freebsd; [
-    pkgs.bsdSetupHook freebsdSetupHook
-    makeMinimal pkgs.mandoc pkgs.groff
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake???
     (if stdenv.hostPlatform == stdenv.buildPlatform
-     then boot-install
-     else install)
+     then buildFreebsd.boot-install
+     else buildFreebsd.install)
   ];
   patches = lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
     ./libnetbsd-do-install.patch
@@ -16,5 +16,4 @@ mkDerivation {
     "STRIP=-s" # flag to install, not command
     "MK_WERROR=no"
   ] ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "INSTALL=boot-install";
-  buildInputs = compatIfNeeded;
 }
diff --git a/pkgs/os-specific/bsd/freebsd/lorder.nix b/pkgs/os-specific/bsd/freebsd/lorder.nix
index b5a23b6a9d7c..30724b493b21 100644
--- a/pkgs/os-specific/bsd/freebsd/lorder.nix
+++ b/pkgs/os-specific/bsd/freebsd/lorder.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, freebsdSetupHook, pkgs }:
+{ mkDerivation, freebsdSetupHook, buildPackages, buildFreebsd, ... }:
 mkDerivation {
   path = "usr.bin/lorder";
   noCC = true;
@@ -9,7 +9,7 @@ mkDerivation {
     chmod +x "$out/bin/lorder"
     mv "lorder.1" "$man/share/man"
   '';
-  nativeBuildInputs = [ pkgs.bsdSetupHook freebsdSetupHook ];
+  nativeBuildInputs = [ buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook ];
   buildInputs = [];
   outputs = [ "out" "man" ];
 }
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index 6b93e413c4d3..38bb81dd7ae3 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -1,11 +1,18 @@
-{ lib, stdenvNoCC, stdenv, hostVersion, runCommand, rsync, source, buildPackages, hostArchBsd, compatIfNeeded, pkgs, tsort, lorder }:
+{ lib, crossLibcStdenv, stdenv, hostVersion, runCommand, source, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, pkgsBuildBuild, overrideCC, ... }:
 lib.makeOverridable (attrs: let
-  stdenv' = if attrs.noCC or false then stdenvNoCC else stdenv;
+  #crossLibcStdenv' = crossLibcStdenv // {
+  #  cc = crossLibcStdenv.cc.override {
+  #    cc = crossLibcStdenv.cc.cc.override {
+  #      enableShared = false;
+  #    };
+  #  };
+  #};
+  stdenv' = if attrs.isStatic or false then crossLibcStdenv else stdenv;  # TODO stdenvNoCC?
 in stdenv'.mkDerivation (rec {
   pname = "${attrs.pname or (baseNameOf attrs.path)}";
   version = hostVersion;
   src = runCommand "${pname}-filtered-src" {
-    nativeBuildInputs = [ rsync ];
+    nativeBuildInputs = [ pkgsBuildBuild.rsync ];
   } ''
     for p in ${lib.concatStringsSep " " ([ attrs.path ] ++ attrs.extraPaths or [])}; do
       set -x
@@ -20,12 +27,12 @@ in stdenv'.mkDerivation (rec {
 
   extraPaths = [ ];
 
-  nativeBuildInputs = with pkgs; with buildPackages.freebsd; [
-    bsdSetupHook freebsdSetupHook
-    makeMinimal
-    install tsort lorder mandoc groff #statHook # TODO remove gnugrep and coreutils
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal  # TODO bmake??
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
   ];
-  buildInputs = compatIfNeeded;
+  buildInputs = compatIfNeeded;  # TODO ?????
 
   HOST_SH = stdenv'.shell;
 
diff --git a/pkgs/os-specific/bsd/freebsd/mknod.nix b/pkgs/os-specific/bsd/freebsd/mknod.nix
index 585d5a63c88c..4c5926f48236 100644
--- a/pkgs/os-specific/bsd/freebsd/mknod.nix
+++ b/pkgs/os-specific/bsd/freebsd/mknod.nix
@@ -1,4 +1,4 @@
-{ mkDerivation }:
+{ mkDerivation, ... }:
 mkDerivation {
   path = "sbin/mknod";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/mtree.nix b/pkgs/os-specific/bsd/freebsd/mtree.nix
index 6f42c19f649d..e4b3c1e5d1c6 100644
--- a/pkgs/os-specific/bsd/freebsd/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/mtree.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, mknod }:
+{ mkDerivation, mknod, ... }:
 mkDerivation {
   path = "contrib/mtree";
   extraPaths = [ mknod.path ];
diff --git a/pkgs/os-specific/bsd/freebsd/rpcgen.nix b/pkgs/os-specific/bsd/freebsd/rpcgen.nix
new file mode 100644
index 000000000000..74c21fa92b36
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/rpcgen.nix
@@ -0,0 +1,21 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "usr.bin/rpcgen";
+  patches = lib.optionals (stdenv.hostPlatform.libc == "glibc") [
+    # `WUNTRACED` is defined privately `bits/waitflags.h` in glibc.
+    # But instead of having a regular header guard, it has some silly
+    # non-modular logic. `stdlib.h` will include it if `sys/wait.h`
+    # hasn't yet been included (for it would first), and vice versa.
+    #
+    # The problem is that with the FreeBSD compat headers, one of
+    # those headers ends up included other headers...which ends up
+    # including the other one, this means by the first time we reach
+    # `#include `<bits/waitflags.h>`, both `_SYS_WAIT_H` and
+    # `_STDLIB_H` are already defined! Thus, we never ned up including
+    # `<bits/waitflags.h>` and defining `WUNTRACED`.
+    #
+    # This hacks around this by manually including `WUNTRACED` until
+    # the problem is fixed properly in glibc.
+    ./rpcgen-glibc-hack.patch
+  ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/source.nix b/pkgs/os-specific/bsd/freebsd/source.nix
index 4aa417999733..c87eda313425 100644
--- a/pkgs/os-specific/bsd/freebsd/source.nix
+++ b/pkgs/os-specific/bsd/freebsd/source.nix
@@ -1,4 +1,4 @@
-{ buildPackages }:
+{ buildPackages, ... }:
 release:
 
 let
diff --git a/pkgs/os-specific/bsd/freebsd/tsort.nix b/pkgs/os-specific/bsd/freebsd/tsort.nix
index 9cb7a8229ca1..1d9fa0a1e1c3 100644
--- a/pkgs/os-specific/bsd/freebsd/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/tsort.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, buildPackages, pkgs }:
+{ mkDerivation, buildPackages, buildFreebsd, ... }:
 mkDerivation {
   path = "usr.bin/tsort";
   extraPaths = ["sys/conf/newvers.sh" "sys/sys/param.h"];  # TODO this was added to fix a error which appeared but may be spurious
@@ -6,9 +6,9 @@ mkDerivation {
     "STRIP=-s" # flag to install, not command
     "TESTSDIR=${builtins.placeholder "test"}"
   ];
-  nativeBuildInputs = with buildPackages.freebsd; [
-    pkgs.bsdSetupHook freebsdSetupHook
-    makeMinimal install pkgs.mandoc pkgs.groff
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.makeMinimal buildFreebsd.install buildPackages.mandoc buildPackages.groff  # TODO bmake???
   ];
   outputs = [ "out" "test" ];
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c373df29b58..7e27927b2dce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17450,7 +17450,7 @@ with pkgs;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
     noLibc = !self.nativeLibc && (self.libc == null);
-    propagateDoc = if nativeTools then false else (stdenv.cc ? "man");
+    propagateDoc = if nativeTools then false else ((stdenv.cc ? "man") && (cc ? "man"));
 
     isGNU = cc.isGNU or false;
     isClang = cc.isClang or false;
@@ -17471,7 +17471,7 @@ with pkgs;
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
-    propagateDoc = if nativeTools then false else (stdenv.cc ? "man");
+    propagateDoc = if nativeTools then false else ((stdenv.cc ? "man") && (bintools ? "man"));
     noLibc = !self.nativeLibc && (self.libc == null);
 
     inherit bintools libc;
