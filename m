From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] Add a million tiny libs and bins
Date: Tue, 12 Sep 2023 18:29:54 +0000
Message-ID: <254801.patch.82b009f188cc@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/82b009f188cca13258048df69ef09e3687adb5ee
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/cap_mkdb.nix   | 10 +++++++
 pkgs/os-specific/bsd/freebsd/default.nix    | 21 +++++++++++--
 pkgs/os-specific/bsd/freebsd/fsck.nix       |  9 ++++++
 pkgs/os-specific/bsd/freebsd/getty.nix      | 19 ++++++++++++
 pkgs/os-specific/bsd/freebsd/id.nix         |  8 +++++
 pkgs/os-specific/bsd/freebsd/include.nix    |  1 +
 pkgs/os-specific/bsd/freebsd/libbsm.nix     | 12 ++++++++
 pkgs/os-specific/bsd/freebsd/libpam.nix     | 33 +++++++++++++++++++++
 pkgs/os-specific/bsd/freebsd/libradius.nix  | 11 +++++++
 pkgs/os-specific/bsd/freebsd/libssh.nix     | 12 ++++++++
 pkgs/os-specific/bsd/freebsd/libtacplus.nix | 11 +++++++
 pkgs/os-specific/bsd/freebsd/libypclnt.nix  | 11 +++++++
 pkgs/os-specific/bsd/freebsd/login.nix      | 27 +++++++++++++++++
 pkgs/os-specific/bsd/freebsd/mount.nix      |  9 ++++++
 pkgs/os-specific/bsd/freebsd/nscd.nix       |  9 ++++++
 pkgs/os-specific/bsd/freebsd/protect.nix    |  8 +++++
 pkgs/os-specific/bsd/freebsd/rc.nix         | 26 +++++++++++++++-
 pkgs/os-specific/bsd/freebsd/rcorder.nix    |  8 +++++
 pkgs/os-specific/bsd/freebsd/setup-hook.sh  |  1 +
 pkgs/os-specific/bsd/freebsd/stat.nix       | 10 +++++++
 pkgs/os-specific/bsd/freebsd/sysctl.nix     | 10 +++++++
 21 files changed, 263 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/cap_mkdb.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/fsck.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/getty.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/id.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libbsm.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libpam.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libradius.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libssh.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libtacplus.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libypclnt.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/login.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/mount.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/nscd.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/protect.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/rcorder.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/stat.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/sysctl.nix

diff --git a/pkgs/os-specific/bsd/freebsd/cap_mkdb.nix b/pkgs/os-specific/bsd/freebsd/cap_mkdb.nix
new file mode 100644
index 000000000000..332aa715c45a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/cap_mkdb.nix
@@ -0,0 +1,10 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "usr.bin/cap_mkdb";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index e6141bb1427a..22523bd3668a 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,6 +1,5 @@
 { stdenv, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, substituteAll, runtimeShell, ... }:
-lib.makeScope newScope (self: with self; {
-  inherit stdenv;
+lib.makeScope newScope (self: with self; { inherit stdenv;
   #stdenv = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
   compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
 
@@ -100,6 +99,24 @@ lib.makeScope newScope (self: with self; {
   librt = callPackage ./librt.nix {};
   init = callPackage ./init.nix {};
   rc = callPackage ./rc.nix {};
+  mount = callPackage ./mount.nix {};
+  fsck = callPackage ./fsck.nix {};
+  nscd = callPackage ./nscd.nix {};
+  sysctl = callPackage ./sysctl.nix {};
+  protect = callPackage ./protect.nix {};
+  id = callPackage ./id.nix {};
+  stat = callPackage ./stat.nix {};
+  rcorder = callPackage ./rcorder.nix {};
+  getty = callPackage ./getty.nix {};
+  login = callPackage ./login.nix {};
+  libpam = callPackage ./libpam.nix {};
+  tacplus = callPackage ./tacplus.nix {};
+  libradius = callPackage ./libradius.nix {};
+  libtacplus = callPackage ./libtacplus.nix {};
+  libypclnt = callPackage ./libypclnt.nix {};
+  libssh = callPackage ./libssh.nix {};
+  libbsm = callPackage ./libbsm.nix {};
+  cap_mkdb = callPackage ./cap_mkdb.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/fsck.nix b/pkgs/os-specific/bsd/freebsd/fsck.nix
new file mode 100644
index 000000000000..431dcb8eaa11
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/fsck.nix
@@ -0,0 +1,9 @@
+{ lib, stdenv, mkDerivation, ... }:
+mkDerivation {
+  path = "sbin/fsck";
+  extraPaths = ["sbin/mount"];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/getty.nix b/pkgs/os-specific/bsd/freebsd/getty.nix
new file mode 100644
index 000000000000..3ea43aaff9cb
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/getty.nix
@@ -0,0 +1,19 @@
+{ mkDerivation, lib, stdenv, login, ... }:
+mkDerivation {
+  path = "libexec/getty";
+
+  postPatch = ''
+    sed -E -i -e "s|/usr/bin/login|${login}/bin/login|g" $BSDSRCDIR/libexec/getty/*.h
+  '';
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+
+  postInstall = ''
+    mkdir -p $out/etc
+    cp $BSDSRCDIR/libexec/getty/gettytab $out/etc/gettytab
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/id.nix b/pkgs/os-specific/bsd/freebsd/id.nix
new file mode 100644
index 000000000000..b25edd9b32c0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/id.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "usr.bin/id";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/include.nix b/pkgs/os-specific/bsd/freebsd/include.nix
index 0e3111a08c28..e493c27b0931 100644
--- a/pkgs/os-specific/bsd/freebsd/include.nix
+++ b/pkgs/os-specific/bsd/freebsd/include.nix
@@ -30,6 +30,7 @@ mkDerivation {
       sed -i -E \
         -e 's_/usr/include_''${INCSDIR0}_' \
         {} \;
+    sed -E -i -e "/_PATH_LOGIN/d" $BSDSRCDIR/include/paths.h
   '';
 
   makeFlags = [
diff --git a/pkgs/os-specific/bsd/freebsd/libbsm.nix b/pkgs/os-specific/bsd/freebsd/libbsm.nix
new file mode 100644
index 000000000000..058b676d5705
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libbsm.nix
@@ -0,0 +1,12 @@
+{ mkDerivation, lib, stdenv, libpam, ... }:
+mkDerivation {
+  path = "lib/libbsm";
+  extraPaths = ["contrib/openbsm"];
+  buildInputs = [libpam];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libpam.nix b/pkgs/os-specific/bsd/freebsd/libpam.nix
new file mode 100644
index 000000000000..4eef44b825f0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libpam.nix
@@ -0,0 +1,33 @@
+{ mkDerivation, lib, stdenv, openssl, libradius, ... }:
+mkDerivation {
+  path = "lib/libpam/libpam";
+  extraPaths = ["lib/libpam" "contrib/openpam" "lib/Makefile.inc" "contrib/pam_modules" "crypto/openssh"];
+  buildInputs = [libradius openssl];
+
+  MK_NIS = "no"; # TODO
+
+  # TODO
+  postPatch = ''
+    sed -E -i -e /pam_tacplus/d $BSDSRCDIR/lib/libpam/modules/modules.inc
+    sed -E -i -e /pam_krb5/d $BSDSRCDIR/lib/libpam/modules/modules.inc
+    sed -E -i -e /pam_ksu/d $BSDSRCDIR/lib/libpam/modules/modules.inc
+    sed -E -i -e /pam_ssh/d $BSDSRCDIR/lib/libpam/modules/modules.inc
+  '';
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
+  '' + ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/lib/libpam/libpam"
+  '';
+
+  MK_TESTS = "no";
+
+  postInstall = ''
+    make $makeFlags installconfig
+
+    export NIX_LDFLAGS="$NIX_LDFLAGS -L$out/lib"
+    make -C $BSDSRCDIR/lib/libpam/modules $makeFlags
+    make -C $BSDSRCDIR/lib/libpam/modules $makeFlags install
+    make -C $BSDSRCDIR/lib/libpam/modules $makeFlags installconfig
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libradius.nix b/pkgs/os-specific/bsd/freebsd/libradius.nix
new file mode 100644
index 000000000000..73490d1e9484
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libradius.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, lib, stdenv, openssl, libmd, ... }:
+mkDerivation {
+  path = "lib/libradius";
+  buildInputs = [libmd openssl];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libssh.nix b/pkgs/os-specific/bsd/freebsd/libssh.nix
new file mode 100644
index 000000000000..e84c0629a136
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libssh.nix
@@ -0,0 +1,12 @@
+{ mkDerivation, lib, stdenv, libpam, ... }:
+mkDerivation {
+  path = "secure/lib/libssh";
+  extraPaths = ["crypto/openssh" "secure/ssh.mk"];
+  buildInputs = [libpam];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libtacplus.nix b/pkgs/os-specific/bsd/freebsd/libtacplus.nix
new file mode 100644
index 000000000000..54da23f03e51
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libtacplus.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, lib, stdenv, libpam, ... }:
+mkDerivation {
+  path = "lib/libtacplus";
+  buildInputs = [libpam];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libypclnt.nix b/pkgs/os-specific/bsd/freebsd/libypclnt.nix
new file mode 100644
index 000000000000..529de5ed9118
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libypclnt.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "lib/libypclnt";
+  extraPaths = ["include/rpcsvc"];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/login.nix b/pkgs/os-specific/bsd/freebsd/login.nix
new file mode 100644
index 000000000000..83ce4a69f131
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/login.nix
@@ -0,0 +1,27 @@
+{ mkDerivation, lib, stdenv, libutil, libpam, libbsm, buildFreebsd, buildPackages, ... }:
+mkDerivation {
+  path = "usr.bin/login";
+  buildInputs = [libutil libpam libbsm];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal  # TODO bmake??
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+    buildFreebsd.cap_mkdb
+  ];
+
+  postPatch = ''
+    sed -E -i -e "s|..DESTDIR./etc|\''${CONFDIR}|g" $BSDSRCDIR/usr.bin/login/Makefile
+  '';
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+  MK_SETUID_LOGIN = "no";
+
+  postInstall = ''
+    mkdir -p $out/etc
+    make $makeFlags installconfig
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/mount.nix b/pkgs/os-specific/bsd/freebsd/mount.nix
new file mode 100644
index 000000000000..93783845b791
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/mount.nix
@@ -0,0 +1,9 @@
+{ lib, stdenv, mkDerivation, libutil, libxo, ... }:
+mkDerivation {
+  path = "sbin/mount";
+  buildInputs = [libutil libxo];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/nscd.nix b/pkgs/os-specific/bsd/freebsd/nscd.nix
new file mode 100644
index 000000000000..e06bd4cb8bb2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/nscd.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, stdenv, lib, libutil,  ... }:
+mkDerivation {
+  path = "usr.sbin/nscd";
+  buildInputs = [libutil];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/protect.nix b/pkgs/os-specific/bsd/freebsd/protect.nix
new file mode 100644
index 000000000000..4f92d19af8b2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/protect.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "usr.bin/protect";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/rc.nix b/pkgs/os-specific/bsd/freebsd/rc.nix
index 147278f1d00d..78d6fc8ffb96 100644
--- a/pkgs/os-specific/bsd/freebsd/rc.nix
+++ b/pkgs/os-specific/bsd/freebsd/rc.nix
@@ -1,4 +1,16 @@
-{lib, stdenv, mkDerivation, ...}:
+{mkDerivation, lib, sysctl, bash, rcorder, bin, stat, id, protect, mount, ...}:
+let
+  rcDepsPath = lib.makeBinPath [
+    sysctl
+    bin
+    bash
+    rcorder
+    stat
+    id
+    mount
+    protect
+  ];
+in
 mkDerivation rec {
   path = "libexec/rc";
 
@@ -12,8 +24,20 @@ mkDerivation rec {
     "rc.shutdown" "rc.subr" "network.subr"
   ];
 
+  patchPhase = ''
+    sed -E -i -e "s|PATH=.*|PATH=${rcDepsPath}|g" $BSDSRCDIR/libexec/rc/rc
+  '' + (let
+    bins = ["/sbin/sysctl" "/usr/bin/protect" "/usr/bin/id" "/bin/ps" "/bin/cpuset" "/usr/bin/stat"
+      "/bin/rm" "/bin/chmod" "/bin/cat" "/bin/sync" "/bin/sleep" "/bin/date"];
+    scripts = ["rc" "rc.initdiskless" "rc.shutdown" "rc.subr" "rc.suspend" "rc.resume"];
+  in lib.concatMapStringsSep "\n" (fname: ''sed -E -i -e "s|${fname}|${lib.last (lib.splitString "/" fname)}|g" $BSDSRCDIR/libexec/rc/{${lib.concatStringsSep "," scripts}}'') bins);
+
+  buildPhase = ":";
+
   installPhase = ''
     install -m 0644 $(eval echo $files) $out/etc
     install -m 0755 $(eval echo $executableFiles) $out/etc
+    #install -m 0755 $BSDSRCDIR/libexec/rc/rc.d/* $out/etc/rc.d.default
+    #rm $out/etc/rc.d.default/Makefile
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/rcorder.nix b/pkgs/os-specific/bsd/freebsd/rcorder.nix
new file mode 100644
index 000000000000..32df7e5e9cfd
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/rcorder.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "sbin/rcorder";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/setup-hook.sh b/pkgs/os-specific/bsd/freebsd/setup-hook.sh
index ea189faf580e..12239c5eb7e4 100644
--- a/pkgs/os-specific/bsd/freebsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/freebsd/setup-hook.sh
@@ -7,6 +7,7 @@ addFreeBSDMakeFlags() {
   makeFlags="LIBEXECDIR=${!outputLib}/libexec $makeFlags"
   makeFlags="LIBDATADIR=${!outputLib}/data $makeFlags"
   makeFlags="INCLUDEDIR=${!outputDev}/include $makeFlags"
+  makeFlags="CONFDIR=${!outputBin}/etc $makeFlags"
 }
 
 postUnpackHooks+=(setFreeBSDSrcTop)
diff --git a/pkgs/os-specific/bsd/freebsd/stat.nix b/pkgs/os-specific/bsd/freebsd/stat.nix
new file mode 100644
index 000000000000..eacd3646353d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/stat.nix
@@ -0,0 +1,10 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "usr.bin/stat";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/sysctl.nix b/pkgs/os-specific/bsd/freebsd/sysctl.nix
new file mode 100644
index 000000000000..79f142353af9
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/sysctl.nix
@@ -0,0 +1,10 @@
+{ mkDerivation, lib, stdenv, ... }:
+mkDerivation {
+  path = "sbin/sysctl";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+
+  MK_TESTS = "no";
+}
