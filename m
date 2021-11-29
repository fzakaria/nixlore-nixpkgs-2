From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt514.qtbase: add fix build for gcc-11 (upstream backports)
Date: Mon, 29 Nov 2021 10:16:16 +0000
Message-ID: <147835.patch.8a647725a6d9@nixpkgs.nixlore.dev>
In-Reply-To: <147835@nixpkgs.nixlore.dev>
References: <147835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147835/commits/8a647725a6d96fabedf90cce97c260067b94d523
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build on `gcc-11` fails as:

    $ nix build --impure --expr 'with import ./. {}; qt514.qtbase.override { stdenv = gcc11Stdenv; }'
    ...
    src/corelib/global/qendian.h:333:54: error: incomplete type 'std::numeric_limits' used in nested name specifier
      333 |     { return QSpecialInteger(std::numeric_limits<T>::min()); }
          |                                                      ^~~

Not applying patches as is as they have minor whitespace conflicts.
---
 .../libraries/qt-5/5.14/default.nix           |  2 ++
 .../qtbase-corelibs-limit.patch               | 35 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/5.14/qtbase.patch.d/qtbase-corelibs-limit.patch

diff --git a/pkgs/development/libraries/qt-5/5.14/default.nix b/pkgs/development/libraries/qt-5/5.14/default.nix
index c12a20dd4daf..ed4ccee8b09b 100644
--- a/pkgs/development/libraries/qt-5/5.14/default.nix
+++ b/pkgs/development/libraries/qt-5/5.14/default.nix
@@ -68,6 +68,8 @@ let
       ./qtbase.patch.d/0009-qtbase-qtpluginpath.patch
       ./qtbase.patch.d/0010-qtbase-assert.patch
       ./qtbase.patch.d/0011-fix-header_module.patch
+
+      ./qtbase.patch.d/qtbase-corelibs-limit.patch
     ];
     qtdeclarative = [ ./qtdeclarative.patch ];
     qtlocation = [ ./qtlocation-gcc-9.patch ];
diff --git a/pkgs/development/libraries/qt-5/5.14/qtbase.patch.d/qtbase-corelibs-limit.patch b/pkgs/development/libraries/qt-5/5.14/qtbase.patch.d/qtbase-corelibs-limit.patch
new file mode 100644
index 000000000000..e05d7ac91b32
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.14/qtbase.patch.d/qtbase-corelibs-limit.patch
@@ -0,0 +1,35 @@
+https://github.com/qt/qtbase/commit/9c56d4da2ff631a8c1c30475bd792f6c86bda53c.patch
+https://github.com/qt/qtbase/commit/813a928c7c3cf98670b6043149880ed5c955efb9.patch
+
+with conflicts fixed.
+--- a/src/corelib/global/qendian.h
++++ b/src/corelib/global/qendian.h
+@@ -44,6 +44,8 @@
+ #include <QtCore/qfloat16.h>
+ #include <QtCore/qglobal.h>
+ 
++#include <limits>
++
+ // include stdlib.h and hope that it defines __GLIBC__ for glibc-based systems
+ #include <stdlib.h>
+ #include <string.h>
+--- a/src/corelib/global/qfloat16.h
++++ b/src/corelib/global/qfloat16.h
+@@ -44,5 +44,6 @@
+ #include <QtCore/qglobal.h>
+ #include <QtCore/qmetatype.h>
++#include <limits>
+ #include <string.h>
+ 
+ #if defined(QT_COMPILER_SUPPORTS_F16C) && defined(__AVX2__) && !defined(__F16C__)
+--- a/src/corelib/text/qbytearraymatcher.h
++++ b/src/corelib/text/qbytearraymatcher.h
+@@ -42,6 +42,8 @@
+ 
+ #include <QtCore/qbytearray.h>
+ 
++#include <limits>
++
+ QT_BEGIN_NAMESPACE
+ 
+ 
