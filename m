From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt5.qtbase: fix build after Darwin stdenv bump
Date: Tue, 30 May 2023 00:10:56 +0000
Message-ID: <234900.patch.d7411c12c12e@nixpkgs.nixlore.dev>
In-Reply-To: <234900@nixpkgs.nixlore.dev>
References: <234900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234900/commits/d7411c12c12eb6ffbae9d31870f6373553ea4ae1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the Darwin stdenv is updated to LLVM 15+, it will switch to
cctools-llvm. The ranlib it provides does not require
`-no_warning_for_no_symbols` or support `-s`.
---
 .../libraries/qt-5/5.15/default.nix           |  3 +++
 .../0015-cctools-llvm-ranlib.patch            | 23 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0015-cctools-llvm-ranlib.patch

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 5f8290090383..9caa514ce763 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -36,6 +36,9 @@ let
       ./qtbase.patch.d/0012-qtbase-tbd-frameworks.patch
 
       ./qtbase.patch.d/0014-aarch64-darwin.patch
+    ] ++ lib.optionals (stdenv.isDarwin && lib.hasPrefix "cctools-llvm" (lib.getName darwin.cctools)) [
+      # When the Darwin stdenv uses llvm-ranlib, it does not support/need -no_warning_for_no_symbols
+      ./qtbase.patch.d/0015-cctools-llvm-ranlib.patch
     ] ++ [
       ./qtbase.patch.d/0003-qtbase-mkspecs.patch
       ./qtbase.patch.d/0004-qtbase-replace-libdir.patch
diff --git a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0015-cctools-llvm-ranlib.patch b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0015-cctools-llvm-ranlib.patch
new file mode 100644
index 000000000000..c07abbb019f7
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0015-cctools-llvm-ranlib.patch
@@ -0,0 +1,23 @@
+diff --git a/mkspecs/common/mac.conf b/mkspecs/common/mac.conf
+index 61bea952b2..eb7622974a 100644
+--- a/mkspecs/common/mac.conf
++++ b/mkspecs/common/mac.conf
+@@ -47,5 +47,5 @@ QMAKE_STRIP             = $${CROSS_COMPILE}strip
+ QMAKE_STRIPFLAGS_LIB   += -S -x
+ 
+ QMAKE_AR                = $${CROSS_COMPILE}ar cq
+-QMAKE_RANLIB            = $${CROSS_COMPILE}ranlib -s
++QMAKE_RANLIB            = $${CROSS_COMPILE}ranlib
+ QMAKE_NM                = $${CROSS_COMPILE}nm -P
+diff --git a/mkspecs/features/mac/no_warn_empty_obj_files.prf b/mkspecs/features/mac/no_warn_empty_obj_files.prf
+index 598938ab12..7d75fa566d 100644
+--- a/mkspecs/features/mac/no_warn_empty_obj_files.prf
++++ b/mkspecs/features/mac/no_warn_empty_obj_files.prf
+@@ -1,7 +1,2 @@
+-# Prevent warnings about object files without any symbols. This is a common
+-# thing in Qt as we tend to build files unconditionally, and then use ifdefs
+-# to compile out parts that are not relevant.
+-QMAKE_RANLIB += -no_warning_for_no_symbols
+-
+ # We have to tell 'ar' to not run ranlib by itself
+ QMAKE_AR += -S
