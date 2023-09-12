From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] freebsd.lib{80211,libxml}: init
Date: Tue, 12 Sep 2023 18:30:13 +0000
Message-ID: <254801.patch.75eb2a5b6cc4@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/75eb2a5b6cc4bbe8feb6875c1e5d9839564845e3
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix   | 106 +++++++++++----------
 pkgs/os-specific/bsd/freebsd/lib80211.nix  |   8 ++
 pkgs/os-specific/bsd/freebsd/libbsdxml.nix |   9 ++
 3 files changed, 71 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/lib80211.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libbsdxml.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 406c139193c0..dfdc09b9e6bc 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -51,82 +51,84 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   };
 
   # core c/c++ deps
-  include = callPackage ./include.nix {};
   csu = callPackage ./csu.nix {};
+  include = callPackage ./include.nix {};
   libc = callPackage ./libc.nix {};
   libcxx = callPackage ./libcxx.nix {};
   libcxxrt = callPackage ./libcxxrt.nix {};
 
   # libs and bins
+  bin = callPackage ./bin.nix {};
+  bintrans = callPackage ./bintrans.nix {};
   bmake = callPackage ./bmake.nix {};
-  install = callPackage ./install.nix {};
-  mtree = callPackage ./mtree.nix {};
-  mknod = callPackage ./mknod.nix {};
-  libnetbsd = callPackage ./libnetbsd.nix {};
-  tsort = callPackage ./tsort.nix {};
-  lorder = callPackage ./lorder.nix {};
-  rpcgen = callPackage ./rpcgen.nix {};
-  getent = callPackage ./getent.nix {};
-  gencat = callPackage ./gencat.nix {};
+  btxld = callPackage ./btxld.nix {};
+  cap_mkdb = callPackage ./cap_mkdb.nix {};
+  config = callPackage ./config.nix {};
   cp = callPackage ./cp.nix {};
-  bin = callPackage ./bin.nix {};
-  less = callPackage ./less.nix {};
-  libkvm = callPackage ./libkvm.nix {};
-  libdl = callPackage ./libdl.nix {};
-  libelf = callPackage ./libelf.nix {};
+  file2c = callPackage ./file2c.nix {};
+  fsck = callPackage ./fsck.nix {};
+  gencat = callPackage ./gencat.nix {};
+  getent = callPackage ./getent.nix {};
+  getty = callPackage ./getty.nix {};
   iconv = callPackage ./iconv.nix {};
+  id = callPackage ./id.nix {};
+  init = callPackage ./init.nix {};
+  install = callPackage ./install.nix {};
+  less = callPackage ./less.nix {};
+  lib80211 = callPackage ./lib80211.nix {};
+  libbsdxml = callPackage ./libbsdxml.nix {};
+  libbsm = callPackage ./libbsm.nix {};
   libcapsicum = callPackage ./libcapsicum.nix {};
   libcasper = callPackage ./libcasper.nix {};
   libcrypt = callPackage ./libcrypt.nix {};
-  libnv = callPackage ./libnv.nix {};
-  libutil = callPackage ./libutil.nix {};
-  libjail = callPackage ./libjail.nix {};
-  libxo = callPackage ./libxo.nix {};
-  libncurses-tinfo = callPackage ./libncurses-tinfo.nix {};
-  libedit = callPackage ./libedit.nix {};
-  libsm = callPackage ./libsm.nix {};
   libdevstat = callPackage ./libdevstat.nix {};
+  libdl = callPackage ./libdl.nix {};
+  libedit = callPackage ./libedit.nix {};
+  libelf = callPackage ./libelf.nix {};
+  libexecinfo = callPackage ./libexecinfo.nix {};
+  libjail = callPackage ./libjail.nix {};
+  libkvm = callPackage ./libkvm.nix {};
   libmemstat = callPackage ./libmemstat.nix {};
+  libncurses-tinfo = callPackage ./libncurses-tinfo.nix {};
+  libnetbsd = callPackage ./libnetbsd.nix {};
+  libnv = callPackage ./libnv.nix {};
+  libpam = callPackage ./libpam.nix {};
   libprocstat = callPackage ./libprocstat.nix {};
-  libexecinfo = callPackage ./libexecinfo.nix {};
-  localedef = callPackage ./localedef.nix {};
+  libradius = callPackage ./libradius.nix {};
+  librt = callPackage ./librt.nix {};
+  libsbuf = callPackage ./libsbuf.nix {};
+  libsm = callPackage ./libsm.nix {};
+  libssh = callPackage ./libssh.nix {};
+  libsysdecode = callPackage ./libsysdecode.nix {};
+  libtacplus = callPackage ./libtacplus.nix {};
+  libutil = callPackage ./libutil.nix {};
+  libxo = callPackage ./libxo.nix {};
+  libypclnt = callPackage ./libypclnt.nix {};
   locale = callPackage ./locale.nix {};
+  localedef = callPackage ./localedef.nix {};
   locales = callPackage ./locales.nix {};
-  config = callPackage ./config.nix {};
-  libsbuf = callPackage ./libsbuf.nix {};
-  file2c = callPackage ./file2c.nix {};
-  bintrans = callPackage ./bintrans.nix {};
-  vtfontcvt = callPackage ./vtfontcvt.nix {};
-  btxld = callPackage ./btxld.nix {};
-  mkimg = callPackage ./mkimg.nix {};
+  login = callPackage ./login.nix {};
+  lorder = callPackage ./lorder.nix {};
   makefs = callPackage ./makefs.nix {};
-  librt = callPackage ./librt.nix {};
-  init = callPackage ./init.nix {};
-  rc = callPackage ./rc.nix {};
+  mkimg = callPackage ./mkimg.nix {};
+  mknod = callPackage ./mknod.nix {};
   mount = callPackage ./mount.nix {};
-  fsck = callPackage ./fsck.nix {};
+  mtree = callPackage ./mtree.nix {};
   nscd = callPackage ./nscd.nix {};
-  sysctl = callPackage ./sysctl.nix {};
   protect = callPackage ./protect.nix {};
-  id = callPackage ./id.nix {};
-  stat = callPackage ./stat.nix {};
-  rcorder = callPackage ./rcorder.nix {};
-  getty = callPackage ./getty.nix {};
-  login = callPackage ./login.nix {};
-  libpam = callPackage ./libpam.nix {};
-  tacplus = callPackage ./tacplus.nix {};
-  libradius = callPackage ./libradius.nix {};
-  libtacplus = callPackage ./libtacplus.nix {};
-  libypclnt = callPackage ./libypclnt.nix {};
-  libssh = callPackage ./libssh.nix {};
-  libbsm = callPackage ./libbsm.nix {};
-  cap_mkdb = callPackage ./cap_mkdb.nix {};
   pwd_mkdb = callPackage ./pwd_mkdb.nix {};
-  truss = callPackage ./truss.nix {};
-  libsysdecode = callPackage ./libsysdecode.nix {};
-  shutdown = callPackage ./shutdown.nix {};
+  rc = callPackage ./rc.nix {};
+  rcorder = callPackage ./rcorder.nix {};
   reboot = callPackage ./reboot.nix {};
+  rpcgen = callPackage ./rpcgen.nix {};
+  shutdown = callPackage ./shutdown.nix {};
+  stat = callPackage ./stat.nix {};
+  sysctl = callPackage ./sysctl.nix {};
   syslogd = callPackage ./syslogd.nix {};
+  tacplus = callPackage ./tacplus.nix {};
+  truss = callPackage ./truss.nix {};
+  tsort = callPackage ./tsort.nix {};
+  vtfontcvt = callPackage ./vtfontcvt.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/lib80211.nix b/pkgs/os-specific/bsd/freebsd/lib80211.nix
new file mode 100644
index 000000000000..590d6abc8bb2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/lib80211.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, lib, stdenv, libsbuf, libbsdxml, ...}:
+mkDerivation {
+  path = "lib/lib80211";
+  buildInputs = [ libsbuf libbsdxml ];
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T -Dwchar_t=int -D_WCHAR_T_DECLARED"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libbsdxml.nix b/pkgs/os-specific/bsd/freebsd/libbsdxml.nix
new file mode 100644
index 000000000000..c8eb3d820683
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libbsdxml.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, lib, stdenv, ...}:
+mkDerivation {
+  path = "lib/libexpat";
+  extraPaths = ["contrib/expat"];
+  buildInputs = [];
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T -Dwchar_t=int -D_WCHAR_T_DECLARED"
+  '';
+}
