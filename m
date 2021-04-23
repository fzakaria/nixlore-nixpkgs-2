From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn3: init at 13_beta
Date: Fri, 23 Apr 2021 15:38:24 +0000
Message-ID: <120352.patch.defadcb57b7a@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352/commits/defadcb57b7afeb184f939463de0419e078bbf66
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn3/default.nix    | 75 +++++++++++++++++++
 .../openvpn3/disable-selinux-build.patch      | 51 +++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +
 3 files changed, 130 insertions(+)
 create mode 100644 pkgs/tools/networking/openvpn3/default.nix
 create mode 100644 pkgs/tools/networking/openvpn3/disable-selinux-build.patch

diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
new file mode 100644
index 000000000000..8d9911b92a13
--- /dev/null
+++ b/pkgs/tools/networking/openvpn3/default.nix
@@ -0,0 +1,75 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, autoconf-archive
+, git
+, pkg-config
+, glib
+, jsoncpp
+, libcap_ng
+, libnl
+, libuuid
+, lz4
+, openssl
+, protobuf
+, python3
+, tinyxml
+
+, docutils
+, jinja2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openvpn3";
+  version = "13_beta";
+
+  src = fetchFromGitHub {
+    owner = "OpenVPN";
+    repo = "openvpn3-linux";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+    sha256 = "087y3j8ndfbw71igv5gk4i7qmyga2ly74v62wpjyfwx0p4cp8wky";
+  };
+
+  postPatch = ''
+    ./update-version-m4.sh
+    patchShebangs ./openvpn3-core/scripts/version
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    docutils
+    git
+    jinja2
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    python3
+  ];
+  buildInputs = [
+    glib
+    jsoncpp
+    libcap_ng
+    libnl
+    libuuid
+    lz4
+    openssl
+    protobuf
+    tinyxml
+  ];
+
+  configureFlags = [ "--disable-selinux-build" ];
+
+  NIX_LDFLAGS = "-lpthread";
+
+  meta = with lib; {
+    description = "OpenVPN 3 Linux client";
+    license = licenses.agpl3Plus;
+    homepage = "https://github.com/OpenVPN/openvpn3-linux/";
+    maintainers = with maintainers; [ shamilton ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/networking/openvpn3/disable-selinux-build.patch b/pkgs/tools/networking/openvpn3/disable-selinux-build.patch
new file mode 100644
index 000000000000..d77586f22955
--- /dev/null
+++ b/pkgs/tools/networking/openvpn3/disable-selinux-build.patch
@@ -0,0 +1,51 @@
+diff --color -ur a/configure.ac b/configure.ac
+--- a/configure.ac	2021-04-23 13:34:21.169989045 +0200
++++ b/configure.ac	2021-04-23 14:53:29.992437006 +0200
+@@ -472,38 +472,17 @@
+ dnl  completely disabled explicitly by providing --disable-selinux-build.
+ dnl  This will also remove related SELinux code paths in the various programs.
+ dnl
+-AC_ARG_ENABLE(
+-     [selinux-build],
+-     [AS_HELP_STRING([--disable-selinux-build],
+-                     [Disables building the SELinux policy])],
+-     [],
+-     [enable_selinux_build="yes"]
+-)
++# AC_ARG_ENABLE(
++#      [selinux-build],
++#      [AS_HELP_STRING([--disable-selinux-build],
++#                      [Disables building the SELinux policy])],
++# )
++AC_ARG_ENABLE([selinux-build],
++    AS_HELP_STRING([--enable-selinux-build], [Enable selinux build]))
+ 
+ dnl  This path is used to detect if the SELinux policy
+ dnl  development files.  By default it will use /usr/share/selinux/devel
+ dnl
+-if test "${enable_selinux_build}" = "yes"; then
+-   AC_ARG_VAR([SELINUX_DEVEL_PATH],
+-           [Directory containing the SELinux policy development files (default: ${datarootdir}/selinux/devel)])
+-   if test -n "${SELINUX_DEVEL_PATH}"; then
+-        selinux_devel_path="${SELINUX_DEVEL_PATH}"
+-   else
+-        AX_RECURSIVE_EVAL([${datarootdir}/selinux/devel], [selinux_devel_path])
+-   fi
+-   AC_MSG_NOTICE([Checking for SELinux policy development files])
+-   AC_CHECK_FILE([${selinux_devel_path}/Makefile], [],
+-                 [AC_CHECK_FILE([/usr/share/selinux/devel],
+-                                [selinux_devel_path="/usr/share/selinux/devel"],
+-                                [enable_selinux_build="no"])])
+-
+-   AC_SUBST([selinux_devel_path])
+-
+-
+-   if test "${enable_selinux_build}" = "yes"; then
+-        AC_DEFINE([ENABLE_SELINUX_BUILD], [1], [Build SELinux policy and enable related code paths])
+-   fi
+-fi
+ AC_SUBST([ENABLE_SELINUX_BUILD])
+ AM_CONDITIONAL([ENABLE_SELINUX_BUILD], [test "$enable_selinux_build" = "yes"])
+ 
+Seulement dans b: good.patch
+Seulement dans b/m4: index.html?p=autoconf-archive.git;a=blob_plain;f=m4%2Fax_pthread.m4
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75dc83b72562..cfb7a402cbfd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7233,6 +7233,10 @@ in
     openvpn_24
     openvpn;
 
+  openvpn3 = callPackage ../tools/networking/openvpn3 {
+    inherit (python3Packages) docutils jinja2;
+  };
+
   openvpn_learnaddress = callPackage ../tools/networking/openvpn/openvpn_learnaddress.nix { };
 
   openvpn-auth-ldap = callPackage ../tools/networking/openvpn/openvpn-auth-ldap.nix {
