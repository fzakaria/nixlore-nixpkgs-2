From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] freebsd.ifconfig: init
Date: Tue, 12 Sep 2023 18:30:14 +0000
Message-ID: <254801.patch.0a2f317b3c4b@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/0a2f317b3c4be61b6147bce28cd8eae61f190b2e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix      |  2 ++
 pkgs/os-specific/bsd/freebsd/ifconfig.nix     | 15 ++++++++
 pkgs/os-specific/bsd/freebsd/libifconfig.nix  | 12 +++++++
 .../freebsd14/libifconfig-no-internal.patch   | 36 +++++++++++++++++++
 4 files changed, 65 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/ifconfig.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libifconfig.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd14/libifconfig-no-internal.patch

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index dfdc09b9e6bc..f1159f0d2053 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -72,6 +72,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   getty = callPackage ./getty.nix {};
   iconv = callPackage ./iconv.nix {};
   id = callPackage ./id.nix {};
+  ifconfig = callPackage ./ifconfig.nix {};
   init = callPackage ./init.nix {};
   install = callPackage ./install.nix {};
   less = callPackage ./less.nix {};
@@ -86,6 +87,7 @@ lib.makeScope newScope (self: with self; { inherit stdenv;
   libedit = callPackage ./libedit.nix {};
   libelf = callPackage ./libelf.nix {};
   libexecinfo = callPackage ./libexecinfo.nix {};
+  libifconfig = callPackage ./libifconfig.nix {};
   libjail = callPackage ./libjail.nix {};
   libkvm = callPackage ./libkvm.nix {};
   libmemstat = callPackage ./libmemstat.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/ifconfig.nix b/pkgs/os-specific/bsd/freebsd/ifconfig.nix
new file mode 100644
index 000000000000..e79893901c72
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/ifconfig.nix
@@ -0,0 +1,15 @@
+{ mkDerivation, lib, stdenv, compatIfNeeded, libifconfig, lib80211, libjail, libnv, ...}:
+mkDerivation {
+  path = "sbin/ifconfig";
+
+  buildInputs = compatIfNeeded ++ [ libifconfig lib80211 libjail libnv ];
+
+  # ifconfig believes libifconfig is internal and thus PIE.
+  # We build libifconfig as an external library
+  MK_PIE = "no";
+
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T -Dwchar_t=int -D_WCHAR_T_DECLARED"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libifconfig.nix b/pkgs/os-specific/bsd/freebsd/libifconfig.nix
new file mode 100644
index 000000000000..91060857ffc2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libifconfig.nix
@@ -0,0 +1,12 @@
+{ mkDerivation, lib, stdenv, buildPackages, patchesRoot, ...}:
+mkDerivation {
+  path = "lib/libifconfig";
+  extraPaths = [ "tools/lua" "lib/libc/Versions.def" ];
+  patches = [ /${patchesRoot}/libifconfig-no-internal.patch ];
+
+  LUA = "${buildPackages.lua}/bin/lua";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T -Dwchar_t=int -D_WCHAR_T_DECLARED"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/libifconfig-no-internal.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/libifconfig-no-internal.patch
new file mode 100644
index 000000000000..a84ca0ff89ff
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/libifconfig-no-internal.patch
@@ -0,0 +1,36 @@
+diff --git a/lib/libifconfig/Makefile b/lib/libifconfig/Makefile
+index 6bdb202bec1d..ebc626901cfc 100644
+--- a/lib/libifconfig/Makefile
++++ b/lib/libifconfig/Makefile
+@@ -1,7 +1,6 @@
+ 
+ PACKAGE=	lib${LIB}
+ LIB=		ifconfig
+-INTERNALLIB=	true
+ 
+ LIBADD=		m
+ 
+@@ -36,8 +35,8 @@ SRCS+=	${GEN}
+ CLEANFILES+= ${GEN}
+ 
+ # If libifconfig become public uncomment those two lines
+-#INCSDIR=	${INCLUDEDIR}
+-#INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
++INCSDIR=	${INCLUDEDIR}
++INCS=		libifconfig.h libifconfig_sfp.h libifconfig_sfp_tables.h
+ 
+ #MAN=		libifconfig.3
+ 
+diff --git a/lib/libifconfig/Symbol.map b/lib/libifconfig/Symbol.map
+index 2d80fb31652a..8b08947112e5 100644
+--- a/lib/libifconfig/Symbol.map
++++ b/lib/libifconfig/Symbol.map
+@@ -2,6 +2,8 @@ FBSD_1.6 {
+ 	ifconfig_bridge_get_bridge_status;
+ 	ifconfig_bridge_free_bridge_status;
+ 	ifconfig_carp_get_info;
++	ifconfig_carp_get_vhid;
++	ifconfig_carp_set_info;
+ 	ifconfig_close;
+ 	ifconfig_create_interface;
+ 	ifconfig_create_interface_vlan;
