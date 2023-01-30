From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qpdfview: move to pkgs/applications/office
Date: Mon, 30 Jan 2023 06:34:59 +0000
Message-ID: <213513.patch.a6deb6e9518e@nixpkgs.nixlore.dev>
In-Reply-To: <213513@nixpkgs.nixlore.dev>
References: <213513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213513/commits/a6deb6e9518ec5f5ecd3805f60c6f07dceb79661
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qpdfview/default.nix   | 59 -------------------
 .../misc/qpdfview/qpdfview-qt515-compat.patch | 17 ------
 pkgs/applications/office/qpdfview/default.nix | 59 +++++++++++++++++++
 .../qpdfview/qpdfview-qt515-compat.patch      | 17 ++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 77 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/misc/qpdfview/default.nix
 delete mode 100644 pkgs/applications/misc/qpdfview/qpdfview-qt515-compat.patch
 create mode 100644 pkgs/applications/office/qpdfview/default.nix
 create mode 100644 pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch

diff --git a/pkgs/applications/misc/qpdfview/default.nix b/pkgs/applications/misc/qpdfview/default.nix
deleted file mode 100644
index db5995149c08..000000000000
--- a/pkgs/applications/misc/qpdfview/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, mkDerivation
-, fetchurl
-, qmake
-, qtbase
-, qtsvg
-, pkg-config
-, poppler
-, djvulibre
-, libspectre
-, cups
-, file
-, ghostscript
-}:
-mkDerivation rec {
-  pname = "qpdfview";
-  version = "0.4.18";
-
-  src = fetchurl {
-    url = "https://launchpad.net/qpdfview/trunk/${version}/+download/qpdfview-${version}.tar.gz";
-    sha256 = "0v1rl126hvblajnph2hkansgi0s8vjdc5yxrm4y3faa0lxzjwr6c";
-  };
-
-  # apply upstream fix for qt5.15 https://bazaar.launchpad.net/~adamreichold/qpdfview/trunk/revision/2104
-  patches = [ ./qpdfview-qt515-compat.patch ];
-
-  nativeBuildInputs = [ qmake pkg-config ];
-  buildInputs = [
-    qtbase
-    qtsvg
-    poppler
-    djvulibre
-    libspectre
-    cups
-    file
-    ghostscript
-  ];
-  preConfigure = ''
-    qmakeFlags+=(*.pro)
-  '';
-
-  qmakeFlags = [
-    "TARGET_INSTALL_PATH=${placeholder "out"}/bin"
-    "PLUGIN_INSTALL_PATH=${placeholder "out"}/lib/qpdfview"
-    "DATA_INSTALL_PATH=${placeholder "out"}/share/qpdfview"
-    "MANUAL_INSTALL_PATH=${placeholder "out"}/share/man/man1"
-    "ICON_INSTALL_PATH=${placeholder "out"}/share/icons/hicolor/scalable/apps"
-    "LAUNCHER_INSTALL_PATH=${placeholder "out"}/share/applications"
-    "APPDATA_INSTALL_PATH=${placeholder "out"}/share/appdata"
-  ];
-
-  meta = with lib; {
-    description = "A tabbed document viewer";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-    homepage = "https://launchpad.net/qpdfview";
-  };
-}
diff --git a/pkgs/applications/misc/qpdfview/qpdfview-qt515-compat.patch b/pkgs/applications/misc/qpdfview/qpdfview-qt515-compat.patch
deleted file mode 100644
index 1fbf5ec3f101..000000000000
--- a/pkgs/applications/misc/qpdfview/qpdfview-qt515-compat.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Fix compatibility with Qt 5.15.
-
-Patch copied from upstream source repository:
-
-https://bazaar.launchpad.net/~adamreichold/qpdfview/trunk/revision/2104
-
---- a/sources/model.h	2017-04-19 21:01:25 +0000
-+++ b/sources/model.h	2020-06-09 06:24:11 +0000
-@@ -24,6 +24,7 @@
- #define DOCUMENTMODEL_H
- 
- #include <QList>
-+#include <QPainterPath>
- #include <QtPlugin>
- #include <QWidget>
- #include <QVector>
-
diff --git a/pkgs/applications/office/qpdfview/default.nix b/pkgs/applications/office/qpdfview/default.nix
new file mode 100644
index 000000000000..db5995149c08
--- /dev/null
+++ b/pkgs/applications/office/qpdfview/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, mkDerivation
+, fetchurl
+, qmake
+, qtbase
+, qtsvg
+, pkg-config
+, poppler
+, djvulibre
+, libspectre
+, cups
+, file
+, ghostscript
+}:
+mkDerivation rec {
+  pname = "qpdfview";
+  version = "0.4.18";
+
+  src = fetchurl {
+    url = "https://launchpad.net/qpdfview/trunk/${version}/+download/qpdfview-${version}.tar.gz";
+    sha256 = "0v1rl126hvblajnph2hkansgi0s8vjdc5yxrm4y3faa0lxzjwr6c";
+  };
+
+  # apply upstream fix for qt5.15 https://bazaar.launchpad.net/~adamreichold/qpdfview/trunk/revision/2104
+  patches = [ ./qpdfview-qt515-compat.patch ];
+
+  nativeBuildInputs = [ qmake pkg-config ];
+  buildInputs = [
+    qtbase
+    qtsvg
+    poppler
+    djvulibre
+    libspectre
+    cups
+    file
+    ghostscript
+  ];
+  preConfigure = ''
+    qmakeFlags+=(*.pro)
+  '';
+
+  qmakeFlags = [
+    "TARGET_INSTALL_PATH=${placeholder "out"}/bin"
+    "PLUGIN_INSTALL_PATH=${placeholder "out"}/lib/qpdfview"
+    "DATA_INSTALL_PATH=${placeholder "out"}/share/qpdfview"
+    "MANUAL_INSTALL_PATH=${placeholder "out"}/share/man/man1"
+    "ICON_INSTALL_PATH=${placeholder "out"}/share/icons/hicolor/scalable/apps"
+    "LAUNCHER_INSTALL_PATH=${placeholder "out"}/share/applications"
+    "APPDATA_INSTALL_PATH=${placeholder "out"}/share/appdata"
+  ];
+
+  meta = with lib; {
+    description = "A tabbed document viewer";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.linux;
+    homepage = "https://launchpad.net/qpdfview";
+  };
+}
diff --git a/pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch b/pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch
new file mode 100644
index 000000000000..1fbf5ec3f101
--- /dev/null
+++ b/pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch
@@ -0,0 +1,17 @@
+Fix compatibility with Qt 5.15.
+
+Patch copied from upstream source repository:
+
+https://bazaar.launchpad.net/~adamreichold/qpdfview/trunk/revision/2104
+
+--- a/sources/model.h	2017-04-19 21:01:25 +0000
++++ b/sources/model.h	2020-06-09 06:24:11 +0000
+@@ -24,6 +24,7 @@
+ #define DOCUMENTMODEL_H
+ 
+ #include <QList>
++#include <QPainterPath>
+ #include <QtPlugin>
+ #include <QWidget>
+ #include <QVector>
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 522d94c60319..1f790684af92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33416,7 +33416,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   };
 
-  qpdfview = libsForQt5.callPackage ../applications/misc/qpdfview {};
+  qpdfview = libsForQt5.callPackage ../applications/office/qpdfview {};
 
   qtile = callPackage ../applications/window-managers/qtile { };
 
