From: "Miroslav Kravec" <kravec.miroslav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvpn3: 13_beta -> 17_beta
Date: Thu, 05 May 2022 16:10:17 +0000
Message-ID: <171678.patch.6be1f286668b@nixpkgs.nixlore.dev>
In-Reply-To: <171678@nixpkgs.nixlore.dev>
References: <171678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171678/commits/6be1f286668bd7cc8cc474e4db863b7329ed8c8e
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn3/default.nix    | 60 +++++++++++--------
 .../openvpn3/disable-selinux-build.patch      | 51 ----------------
 2 files changed, 34 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/tools/networking/openvpn3/disable-selinux-build.patch

diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
index 8d9911b92a13..7453d0d8d24c 100644
--- a/pkgs/tools/networking/openvpn3/default.nix
+++ b/pkgs/tools/networking/openvpn3/default.nix
@@ -1,28 +1,29 @@
 { lib
 , stdenv
 , fetchFromGitHub
+
+# buildtime
 , autoreconfHook
 , autoconf-archive
+, docutils
+, jinja2
 , git
 , pkg-config
-, glib
+, lz4
 , jsoncpp
-, libcap_ng
-, libnl
+, glib
 , libuuid
-, lz4
+, libcap_ng
 , openssl
-, protobuf
-, python3
-, tinyxml
+, tinyxml-2
 
-, docutils
-, jinja2
+# runtime
+, python3
 }:
 
 stdenv.mkDerivation rec {
   pname = "openvpn3";
-  version = "13_beta";
+  version = "17_beta";
 
   src = fetchFromGitHub {
     owner = "OpenVPN";
@@ -30,35 +31,42 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     fetchSubmodules = true;
     leaveDotGit = true;
-    sha256 = "087y3j8ndfbw71igv5gk4i7qmyga2ly74v62wpjyfwx0p4cp8wky";
-  };
+    sha256 = "0cfb1zffrgwlgvwlxv48051w31hyyv5yfnbvy494axp0a8fw9dpl";
+    postFetch = ''
+      cd "$out"
+
+      substituteInPlace "./update-version-m4.sh" \
+        --replace '$(git describe --always --tags)' "v${version}"
 
-  postPatch = ''
-    ./update-version-m4.sh
-    patchShebangs ./openvpn3-core/scripts/version
-  '';
+      patchShebangs ./openvpn3-core/scripts/version
+
+      ./update-version-m4.sh
+      ./openvpn3-core/scripts/version | tee ./openvpn3-core-version
+
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
 
   nativeBuildInputs = [
     autoreconfHook
     autoconf-archive
     docutils
-    git
     jinja2
     pkg-config
   ];
-  propagatedBuildInputs = [
-    python3
-  ];
+
   buildInputs = [
-    glib
+    lz4
     jsoncpp
-    libcap_ng
-    libnl
+    glib
     libuuid
-    lz4
+    libcap_ng
     openssl
-    protobuf
-    tinyxml
+    tinyxml-2
+  ];
+
+  propagatedbuildinputs = [
+    python3
   ];
 
   configureFlags = [ "--disable-selinux-build" ];
diff --git a/pkgs/tools/networking/openvpn3/disable-selinux-build.patch b/pkgs/tools/networking/openvpn3/disable-selinux-build.patch
deleted file mode 100644
index d77586f22955..000000000000
--- a/pkgs/tools/networking/openvpn3/disable-selinux-build.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-diff --color -ur a/configure.ac b/configure.ac
---- a/configure.ac	2021-04-23 13:34:21.169989045 +0200
-+++ b/configure.ac	2021-04-23 14:53:29.992437006 +0200
-@@ -472,38 +472,17 @@
- dnl  completely disabled explicitly by providing --disable-selinux-build.
- dnl  This will also remove related SELinux code paths in the various programs.
- dnl
--AC_ARG_ENABLE(
--     [selinux-build],
--     [AS_HELP_STRING([--disable-selinux-build],
--                     [Disables building the SELinux policy])],
--     [],
--     [enable_selinux_build="yes"]
--)
-+# AC_ARG_ENABLE(
-+#      [selinux-build],
-+#      [AS_HELP_STRING([--disable-selinux-build],
-+#                      [Disables building the SELinux policy])],
-+# )
-+AC_ARG_ENABLE([selinux-build],
-+    AS_HELP_STRING([--enable-selinux-build], [Enable selinux build]))
- 
- dnl  This path is used to detect if the SELinux policy
- dnl  development files.  By default it will use /usr/share/selinux/devel
- dnl
--if test "${enable_selinux_build}" = "yes"; then
--   AC_ARG_VAR([SELINUX_DEVEL_PATH],
--           [Directory containing the SELinux policy development files (default: ${datarootdir}/selinux/devel)])
--   if test -n "${SELINUX_DEVEL_PATH}"; then
--        selinux_devel_path="${SELINUX_DEVEL_PATH}"
--   else
--        AX_RECURSIVE_EVAL([${datarootdir}/selinux/devel], [selinux_devel_path])
--   fi
--   AC_MSG_NOTICE([Checking for SELinux policy development files])
--   AC_CHECK_FILE([${selinux_devel_path}/Makefile], [],
--                 [AC_CHECK_FILE([/usr/share/selinux/devel],
--                                [selinux_devel_path="/usr/share/selinux/devel"],
--                                [enable_selinux_build="no"])])
--
--   AC_SUBST([selinux_devel_path])
--
--
--   if test "${enable_selinux_build}" = "yes"; then
--        AC_DEFINE([ENABLE_SELINUX_BUILD], [1], [Build SELinux policy and enable related code paths])
--   fi
--fi
- AC_SUBST([ENABLE_SELINUX_BUILD])
- AM_CONDITIONAL([ENABLE_SELINUX_BUILD], [test "$enable_selinux_build" = "yes"])
- 
-Seulement dans b: good.patch
-Seulement dans b/m4: index.html?p=autoconf-archive.git;a=blob_plain;f=m4%2Fax_pthread.m4
