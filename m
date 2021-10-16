From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] qarmaForQt6: update patch TODO fixup 5f48ab435
Date: Sat, 16 Oct 2021 14:45:46 +0000
Message-ID: <141883.patch.fcf4c7f4d0e2@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/fcf4c7f4d0e2744ee3457be6d0a5a96e101e0efa
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qarma-for-qt6/default.nix     | 15 ++++++++--
 pkgs/tools/misc/qarma-for-qt6/qarma-qt6.patch | 28 +++++++++++--------
 2 files changed, 30 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/qarma-for-qt6/default.nix b/pkgs/tools/misc/qarma-for-qt6/default.nix
index ef2a3453e373..988503945fa4 100644
--- a/pkgs/tools/misc/qarma-for-qt6/default.nix
+++ b/pkgs/tools/misc/qarma-for-qt6/default.nix
@@ -1,6 +1,11 @@
 /*
 qt6 build is failing
 https://github.com/luebking/qarma/issues/41
+
+FIXME broken cmake files in qtbase?
+  #include <QX11Application>
+  QX11Application: No such file or directory
+  should be provided by /nix/store/*-qtbase-6.2.1-dev/include/QtGui/qguiapplication_platform.h
 */
 
 { mkDerivation
@@ -36,11 +41,17 @@ mkDerivation rec {
     ./qarma-qt6.patch
   ];
 
-  patchPhase = ''
-    sed -i.bak -E -e "s,(target\.path \+=) /usr/bin,\1 $out/bin," -e 's/x11extras/core-private/g' qarma.pro
+  postPatch = ''
+    # TODO fix upstream?
+    sed -i -E -e "s,(target\.path \+=) /usr/bin,\1 $out/bin," qarma.pro
+
     qmake2cmake qarma.pro
   '';
 
+  cmakeFlags = [
+    #"-DCMAKE_FIND_DEBUG_MODE=TRUE" "--trace-expand" # debug
+  ];
+
   buildInputs = [
     qtbase qtbase.dev qt5compat qt5compat.dev
     libglvnd libxkbcommon vulkan-headers
diff --git a/pkgs/tools/misc/qarma-for-qt6/qarma-qt6.patch b/pkgs/tools/misc/qarma-for-qt6/qarma-qt6.patch
index 545281dbb298..c78801cf3dda 100644
--- a/pkgs/tools/misc/qarma-for-qt6/qarma-qt6.patch
+++ b/pkgs/tools/misc/qarma-for-qt6/qarma-qt6.patch
@@ -1,8 +1,22 @@
+commit e6f53948cd203e5f66f660474162ba2f01f1b3dc
+Author: Thomas Lübking <thomas.luebking@gmail.com>
+Date:   Mon Nov 8 15:24:11 2021 +0100
+
+    attempted Qt6 fix
+
 diff --git a/Qarma.cpp b/Qarma.cpp
-index ddf8592..6dc46d0 100644
+index bab600e..63abc32 100644
 --- a/Qarma.cpp
 +++ b/Qarma.cpp
-@@ -156,7 +156,11 @@ private:
+@@ -28,7 +28,6 @@
+ #include <QDBusConnection>
+ #include <QDBusConnectionInterface>
+ #include <QDBusInterface>
+-#include <QDesktopWidget>
+ #include <QDialogButtonBox>
+ #include <QEvent>
+ #include <QFileDialog>
+@@ -156,7 +155,11 @@ private:
  InputGuard *InputGuard::s_instance = NULL;
  
  #ifdef WS_X11
@@ -14,15 +28,7 @@ index ddf8592..6dc46d0 100644
  #include <X11/Xlib.h>
  #endif
  
-@@ -271,6 +275,7 @@ Qarma::Qarma(int &argc, char **argv) : QApplication(argc, argv)
-         QWindow *w = new QWindow;
-         w->setVisible(true);
-         m_caption = w->title();
-+        m_dialog->setWindowTitle(m_caption);
-         delete w;
- #endif
-         // close on ctrl+return in addition to ctrl+enter
-@@ -325,7 +330,13 @@ Qarma::Qarma(int &argc, char **argv) : QApplication(argc, argv)
+@@ -345,7 +348,13 @@ Qarma::Qarma(int &argc, char **argv) : QApplication(argc, argv)
          if (m_parentWindow) {
  #ifdef WS_X11
              m_dialog->setAttribute(Qt::WA_X11BypassTransientForHint);
