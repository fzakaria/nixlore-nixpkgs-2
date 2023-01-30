From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qpdfview: 0.4.18 -> 0.5.0
Date: Mon, 30 Jan 2023 06:35:00 +0000
Message-ID: <213513.patch.9dc19ace3a66@nixpkgs.nixlore.dev>
In-Reply-To: <213513@nixpkgs.nixlore.dev>
References: <213513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213513/commits/9dc19ace3a66d8f6369f2394ae2501506b32b8da
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qpdfview/default.nix   | 15 +++++++++------
 .../office/qpdfview/qpdfview-qt515-compat.patch | 17 -----------------
 2 files changed, 9 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch

diff --git a/pkgs/applications/office/qpdfview/default.nix b/pkgs/applications/office/qpdfview/default.nix
index db5995149c08..6cc26c95a05b 100644
--- a/pkgs/applications/office/qpdfview/default.nix
+++ b/pkgs/applications/office/qpdfview/default.nix
@@ -12,19 +12,21 @@
 , file
 , ghostscript
 }:
+
 mkDerivation rec {
   pname = "qpdfview";
-  version = "0.4.18";
+  version = "0.5.0";
 
   src = fetchurl {
-    url = "https://launchpad.net/qpdfview/trunk/${version}/+download/qpdfview-${version}.tar.gz";
-    sha256 = "0v1rl126hvblajnph2hkansgi0s8vjdc5yxrm4y3faa0lxzjwr6c";
+    url = "https://launchpad.net/qpdfview/trunk/${version}/+download/qpdfview-0.5.tar.gz";
+    hash = "sha256-RO/EQKRhy911eps5bxRh7novQ2ToHfVb0CIfkQIZvpk=";
   };
 
-  # apply upstream fix for qt5.15 https://bazaar.launchpad.net/~adamreichold/qpdfview/trunk/revision/2104
-  patches = [ ./qpdfview-qt515-compat.patch ];
+  nativeBuildInputs = [
+    qmake
+    pkg-config
+  ];
 
-  nativeBuildInputs = [ qmake pkg-config ];
   buildInputs = [
     qtbase
     qtsvg
@@ -35,6 +37,7 @@ mkDerivation rec {
     file
     ghostscript
   ];
+
   preConfigure = ''
     qmakeFlags+=(*.pro)
   '';
diff --git a/pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch b/pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch
deleted file mode 100644
index 1fbf5ec3f101..000000000000
--- a/pkgs/applications/office/qpdfview/qpdfview-qt515-compat.patch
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
