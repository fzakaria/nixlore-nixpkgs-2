From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/47] deepin.dde-file-manager: 5.0.0 -> 5.1.1.25
Date: Tue, 07 Jul 2020 19:36:01 +0000
Message-ID: <92625.patch.5b8c48e17fde@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/5b8c48e17fde2297eb210a94810f67fd2e24c0a7
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...de-file-manager.fix-mime-cache-paths.patch | 14 ++---
 .../dde-file-manager.fix-paths.patch          | 45 ++++------------
 .../dde-file-manager.pixmaps-paths.patch      |  8 +--
 .../deepin/dde-file-manager/default.nix       | 54 +++++++------------
 4 files changed, 42 insertions(+), 79 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch
index 253a67b04ec7..7e414ae6553c 100644
--- a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch
+++ b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-mime-cache-paths.patch
@@ -1,7 +1,7 @@
-From 29f4ad88e2294ae70b10180e7361d135c4e5c896 Mon Sep 17 00:00:00 2001
+From 5b46017fbca78f8229f0426fecb57b5620c80028 Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
 Date: Mon, 13 May 2019 00:09:42 -0300
-Subject: [PATCH 2/2] Use XDG to look for mime cache
+Subject: [PATCH 2/4] Use XDG to look for mime cache
 
 ---
  .../shutil/mimesappsmanager.cpp               | 230 ++++++++++--------
@@ -9,10 +9,10 @@ Subject: [PATCH 2/2] Use XDG to look for mime cache
  2 files changed, 125 insertions(+), 111 deletions(-)
 
 diff --git a/dde-file-manager-lib/shutil/mimesappsmanager.cpp b/dde-file-manager-lib/shutil/mimesappsmanager.cpp
-index c9e53630..7a21df51 100644
+index ce14ecc1..e9796631 100644
 --- a/dde-file-manager-lib/shutil/mimesappsmanager.cpp
 +++ b/dde-file-manager-lib/shutil/mimesappsmanager.cpp
-@@ -552,14 +552,20 @@ QString MimesAppsManager::getMimeAppsCacheFile()
+@@ -558,14 +558,20 @@ QString MimesAppsManager::getMimeAppsCacheFile()
      return QString("%1/%2").arg(DFMStandardPaths::location(DFMStandardPaths::CachePath), "MimeApps.json");
  }
  
@@ -37,7 +37,7 @@ index c9e53630..7a21df51 100644
  }
  
  QString MimesAppsManager::getDesktopFilesCacheFile()
-@@ -574,23 +580,27 @@ QString MimesAppsManager::getDesktopIconsCacheFile()
+@@ -580,23 +586,27 @@ QString MimesAppsManager::getDesktopIconsCacheFile()
  
  QStringList MimesAppsManager::getDesktopFiles()
  {
@@ -78,7 +78,7 @@ index c9e53630..7a21df51 100644
  }
  
  QMap<QString, DesktopFile> MimesAppsManager::getDesktopObjs()
-@@ -663,124 +673,128 @@ void MimesAppsManager::initMimeTypeApps()
+@@ -669,124 +679,128 @@ void MimesAppsManager::initMimeTypeApps()
          MimeApps.insert(key, orderApps);
      }
  
@@ -319,5 +319,5 @@ index 223c80aa..00a61302 100644
      static void initMimeTypeApps();
      static void loadDDEMimeTypes();
 -- 
-2.21.0
+2.26.2
 
diff --git a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-paths.patch b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-paths.patch
index 3ced15e7e5a4..003f78810bb4 100644
--- a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-paths.patch
+++ b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.fix-paths.patch
@@ -1,19 +1,19 @@
-From e68d983a6befd223087916cb3fe31baee77decc4 Mon Sep 17 00:00:00 2001
+From 3491f34683461734f562610ffd3573e1802004b0 Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
 Date: Sun, 12 May 2019 08:50:07 -0300
-Subject: [PATCH 1/2] Use qt library to determine where to look for application
+Subject: [PATCH 1/4] Use qt library to determine where to look for application
  files
 
 ---
- dde-file-manager-lib/shutil/fileutils.cpp     | 34 ++++++++++++-------
- .../shutil/mimesappsmanager.cpp               | 11 ++----
- 2 files changed, 25 insertions(+), 20 deletions(-)
+ dde-file-manager-lib/shutil/fileutils.cpp      | 18 ++++++++++++------
+ .../shutil/mimesappsmanager.cpp                | 11 +++--------
+ 2 files changed, 15 insertions(+), 14 deletions(-)
 
 diff --git a/dde-file-manager-lib/shutil/fileutils.cpp b/dde-file-manager-lib/shutil/fileutils.cpp
-index ae8120d3..d6a0573a 100644
+index 5a5c8dd2..be6aa181 100644
 --- a/dde-file-manager-lib/shutil/fileutils.cpp
 +++ b/dde-file-manager-lib/shutil/fileutils.cpp
-@@ -242,13 +242,19 @@ bool FileUtils::isArchive(const QString &path)
+@@ -243,13 +243,19 @@ bool FileUtils::isArchive(const QString &path)
   */
  QStringList FileUtils::getApplicationNames() {
    QStringList appNames;
@@ -38,35 +38,12 @@ index ae8120d3..d6a0573a 100644
 +  
    return appNames;
  }
- //---------------------------------------------------------------------------
-@@ -259,12 +265,16 @@ QStringList FileUtils::getApplicationNames() {
-  */
- QList<DesktopFile> FileUtils::getApplications() {
-   QList<DesktopFile> apps;
--  QDirIterator it("/usr/share/applications", QStringList("*.desktop"),
--                  QDir::Files | QDir::NoDotAndDotDot,
--                  QDirIterator::Subdirectories);
--  while (it.hasNext()) {
--    it.next();
--    apps.append(DesktopFile(it.filePath()));
-+  const QStringList desktopDirs = QStandardPaths::standardLocations(QStandardPaths::ApplicationsLocation);
-+  qDebug() << "dde-file-manager getApplications desktopDirs:" << desktopDirs;
-+  for (const QString &dir : desktopDirs) {
-+    QDirIterator it(dir, QStringList("*.desktop"),
-+                    QDir::Files | QDir::NoDotAndDotDot,
-+                    QDirIterator::Subdirectories);
-+    while (it.hasNext()) {
-+      it.next();
-+      apps.append(DesktopFile(it.filePath()));
-+    }
-   }
-   return apps;
- }
+ 
 diff --git a/dde-file-manager-lib/shutil/mimesappsmanager.cpp b/dde-file-manager-lib/shutil/mimesappsmanager.cpp
-index c6149702..c9e53630 100644
+index ed5f629d..ce14ecc1 100644
 --- a/dde-file-manager-lib/shutil/mimesappsmanager.cpp
 +++ b/dde-file-manager-lib/shutil/mimesappsmanager.cpp
-@@ -542,14 +542,9 @@ QStringList MimesAppsManager::getrecommendedAppsFromMimeWhiteList(const DUrl &ur
+@@ -548,14 +548,9 @@ QStringList MimesAppsManager::getrecommendedAppsFromMimeWhiteList(const DUrl &ur
  
  QStringList MimesAppsManager::getApplicationsFolders()
  {
@@ -85,5 +62,5 @@ index c6149702..c9e53630 100644
  
  QString MimesAppsManager::getMimeAppsCacheFile()
 -- 
-2.21.0
+2.26.2
 
diff --git a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.pixmaps-paths.patch b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.pixmaps-paths.patch
index 582760e6db2a..3ddab3d06376 100644
--- a/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.pixmaps-paths.patch
+++ b/pkgs/desktops/deepin/dde-file-manager/dde-file-manager.pixmaps-paths.patch
@@ -1,4 +1,4 @@
-From 084c3cfcf4995c109ca2e96f042fe341f925b0b4 Mon Sep 17 00:00:00 2001
+From e4d6d51646c00ef74080d2b0e7027610a34278a9 Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
 Date: Thu, 16 May 2019 19:00:52 -0300
 Subject: [PATCH 4/4] Use xdg to look for pixmap icons
@@ -8,10 +8,10 @@ Subject: [PATCH 4/4] Use xdg to look for pixmap icons
  1 file changed, 10 insertions(+), 5 deletions(-)
 
 diff --git a/dde-file-manager-lib/shutil/fileutils.cpp b/dde-file-manager-lib/shutil/fileutils.cpp
-index d6a0573a..e912e7c2 100644
+index be6aa181..ef058843 100644
 --- a/dde-file-manager-lib/shutil/fileutils.cpp
 +++ b/dde-file-manager-lib/shutil/fileutils.cpp
-@@ -362,11 +362,16 @@ QIcon FileUtils::searchAppIcon(const DesktopFile &app,
+@@ -343,11 +343,16 @@ QIcon FileUtils::searchAppIcon(const DesktopFile &app,
    }
  
    // Last chance
@@ -34,5 +34,5 @@ index d6a0573a..e912e7c2 100644
  
    // Default icon
 -- 
-2.21.0
+2.26.2
 
diff --git a/pkgs/desktops/deepin/dde-file-manager/default.nix b/pkgs/desktops/deepin/dde-file-manager/default.nix
index 4258e2aa859e..75db43345f0b 100644
--- a/pkgs/desktops/deepin/dde-file-manager/default.nix
+++ b/pkgs/desktops/deepin/dde-file-manager/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , avfs
 , dde-daemon
 , dde-dock
@@ -15,10 +15,10 @@
 , deepin-shortcut-viewer
 , deepin-terminal
 , disomaster
-, dtkcore
 , dtkwidget
 , ffmpegthumbnailer
 , file
+, gio-qt
 , glib
 , gnugrep
 , gsettings-qt
@@ -26,7 +26,9 @@
 , jemalloc
 , kcodecs
 , libX11
+, libmediainfo, libzen
 , libsecret
+, lxqt
 , polkit
 , polkit-qt
 , poppler
@@ -50,20 +52,20 @@
 
 mkDerivation rec {
   pname = "dde-file-manager";
-  version = "5.0.0";
+  version = "5.1.1.25";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0n2nl09anqdq0n5yn688n385rn81lcpybs0sa8m311k3k9ndkkyr";
+    sha256 = "1p79g709cicz2bjqp96qij3glhs5chgvx5ch0175r31a66bkmsg7";
   };
 
   nativeBuildInputs = [
     deepin.setupHook
     qmake
     qttools
-    pkgconfig
+    pkg-config
     deepin-gettext-tools
     wrapGAppsHook
   ];
@@ -80,17 +82,19 @@ mkDerivation rec {
     deepin-shortcut-viewer
     deepin-terminal
     disomaster
-    dtkcore
     dtkwidget
     ffmpegthumbnailer
     file
+    gio-qt
     glib
     gnugrep
     gsettings-qt
     gvfs
     jemalloc
     kcodecs
+    libmediainfo libzen
     libsecret
+    lxqt.libqtxdg
     polkit
     polkit-qt
     poppler
@@ -123,10 +127,11 @@ mkDerivation rec {
     patchShebangs dde-desktop/translate_generation.sh
     patchShebangs dde-desktop/translate_ts2desktop.sh
     patchShebangs dde-file-manager-lib/generate_translations.sh
+    patchShebangs dde-file-manager-lib/update_translations.sh
+    patchShebangs dde-file-manager-plugins/generate_translations.sh
+    patchShebangs dde-file-manager-plugins/update_translations.sh
     patchShebangs dde-file-manager/generate_translations.sh
     patchShebangs dde-file-manager/translate_ts2desktop.sh
-    patchShebangs usb-device-formatter/generate_translations.sh
-    patchShebangs usb-device-formatter/translate_ts2desktop.sh
 
     # x-terminal-emulator is a virtual package in Debian systems. The
     # terminal emulator is configured by Debian's alternative system.
@@ -162,9 +167,7 @@ mkDerivation rec {
       dde-desktop/translate_desktop2ts.sh \
       dde-desktop/translate_ts2desktop.sh \
       dde-file-manager/translate_desktop2ts.sh \
-      dde-file-manager/translate_ts2desktop.sh \
-      usb-device-formatter/translate_desktop2ts.sh \
-      usb-device-formatter/translate_ts2desktop.sh
+      dde-file-manager/translate_ts2desktop.sh
 
     fixPath ${avfs} /usr/bin/mountavfs dde-file-manager-lib/shutil/fileutils.cpp
     fixPath ${avfs} /usr/bin/umountavfs dde-file-manager-lib/shutil/fileutils.cpp
@@ -172,13 +175,6 @@ mkDerivation rec {
     fixPath ${deepin-terminal} /usr/bin/deepin-terminal \
       dde-file-manager-lib/shutil/fileutils.cpp
 
-    fixPath $out /usr/share/dde-file-manager \
-      dde-sharefiles/appbase.pri \
-      dde-sharefiles/dde-sharefiles.pro
-
-    fixPath $out /usr/share/usb-device-formatter \
-      usb-device-formatter/main.cpp
-
     fixPath $out /usr/share/applications \
       dde-file-manager/mips/dde-file-manager-autostart.desktop \
       dde-desktop/development.pri
@@ -193,16 +189,13 @@ mkDerivation rec {
       dde-file-manager-daemon/dde-file-manager-daemon.pro \
       dde-file-manager-lib/dde-file-manager-lib.pro \
       dde-file-manager-lib/pkexec/com.deepin.pkexec.dde-file-manager.policy \
-      dde-file-manager/dde-file-manager-xdg-autostart.desktop \
       dde-file-manager/dde-file-manager.desktop \
       dde-file-manager/dde-file-manager.pro \
       dde-file-manager/mips/dde-file-manager-autostart.desktop \
       dde-file-manager/mips/dde-file-manager.desktop \
-      dde-file-manager/pkexec/com.deepin.pkexec.dde-file-manager.policy \
-      usb-device-formatter/pkexec/com.deepin.pkexec.usb-device-formatter.policy \
-      usb-device-formatter/usb-device-formatter.desktop \
-      usb-device-formatter/usb-device-formatter.pro
-      fixPath $out /etc \
+      dde-file-manager/pkexec/com.deepin.pkexec.dde-file-manager.policy
+
+    fixPath $out /etc \
       dde-file-manager/dde-file-manager.pro \
       dde-file-manager-daemon/dde-file-manager-daemon.pro
 
@@ -213,10 +206,7 @@ mkDerivation rec {
       dde-desktop/development.pri \
       dde-dock-plugins/disk-mount/disk-mount.pro \
       dde-file-manager-daemon/dde-file-manager-daemon.pro \
-      usb-device-formatter/usb-device-formatter.pro
-
-    sed -i -e "s,xdg-user-dir,${xdg-user-dirs}/bin/xdg-user-dir," \
-      dde-file-manager/dde-xdg-user-dirs-update
+      gschema/gschema.pro
 
     sed -i -e "s,Exec=dde-file-manager,Exec=$out/bin/dde-file-manager," \
       dde-file-manager/dde-file-manager.desktop
@@ -266,14 +256,11 @@ mkDerivation rec {
     "CONFIG+=DISABLE_FFMPEG"
   ];
 
-  preBuild = ''
-    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${zlib}/lib";
-    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${libX11}/lib";
-  '';
-
   dontWrapQtApps = true;
 
   preFixup = ''
+    glib-compile-schemas ${glib.makeSchemaPath "$out" "${pname}-${version}"}
+
     gappsWrapperArgs+=(
       "''${qtWrapperArgs[@]}"
     )
@@ -281,7 +268,6 @@ mkDerivation rec {
 
   postFixup = ''
     # debuging
-    unset LD_LIBRARY_PATH
     searchForUnresolvedDLL $out
     searchHardCodedPaths $out
   '';
