From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/47] deepin.dde-control-center: 5.0.0 -> 5.3.0.9
Date: Tue, 07 Jul 2020 19:36:17 +0000
Message-ID: <92625.patch.6bfd0cec397f@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/6bfd0cec397f35c4be487e81c780dca5d281a1df
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/dde-control-center/default.nix     | 61 +++++++++++++++----
 .../deepin/dde-control-center/fix-paths.patch | 52 ++++++++--------
 2 files changed, 75 insertions(+), 38 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-control-center/default.nix b/pkgs/desktops/deepin/dde-control-center/default.nix
index 850e39b93676..e3e02e3ee567 100644
--- a/pkgs/desktops/deepin/dde-control-center/default.nix
+++ b/pkgs/desktops/deepin/dde-control-center/default.nix
@@ -1,7 +1,8 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, fetchpatch
+, pkg-config
 , cmake
 , deepin
 , qttools
@@ -9,7 +10,6 @@
 , networkmanager
 , qtsvg
 , qtx11extras
-, dtkcore
 , dtkwidget
 , geoip
 , gsettings-qt
@@ -24,34 +24,34 @@
 , qt5integration
 , deepin-desktop-base
 , deepin-desktop-schemas
-, dbus
 , systemd
 , dde-qt-dbus-factory
 , qtmultimedia
 , qtbase
 , glib
 , gnome3
-, which
 , substituteAll
 , tzdata
+, udisks2-qt5
+, libpwquality
 , wrapGAppsHook
 }:
 
 mkDerivation rec {
   pname = "dde-control-center";
-  version = "5.0.0";
+  version = "5.3.0.9";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "10bx8bpvi3ib32a3l4nyb1j0iq3bch8jm9wfm6d5v0ym1zb92x3b";
+    sha256 = "19ahksgs4zjqg1g51rpfl8d9y27pdvjmwwbq4z9g7h3f3jl959c8";
   };
 
   nativeBuildInputs = [
     cmake
     deepin.setupHook
-    pkgconfig
+    pkg-config
     wrapGAppsHook
   ];
 
@@ -62,7 +62,6 @@ mkDerivation rec {
     dde-qt-dbus-factory
     deepin-desktop-base
     deepin-desktop-schemas
-    dtkcore
     dtkwidget
     fontconfig
     freetype
@@ -73,6 +72,7 @@ mkDerivation rec {
     gnome3.networkmanager-openvpn
     gnome3.networkmanager-vpnc
     gsettings-qt
+    libpwquality
     mtdev
     networkmanager-qt
     qt5integration
@@ -82,6 +82,7 @@ mkDerivation rec {
     qtsvg
     qttools
     qtx11extras
+    udisks2-qt5
     xorg.libX11
     xorg.libXext
     xorg.libXrandr
@@ -94,10 +95,18 @@ mkDerivation rec {
   ];
 
   patches = [
+    (fetchpatch {
+      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/packages/deepin-control-center/trunk/deepin-control-center-no-user-experience.patch";
+      sha256 = "0n4kzk7vc5hai4fi9wga64756y4zms9hy504bddasvqsg8sw0mw7";
+    })
+    # (fetchpatch {
+    #   name = "deepin-control-center-build-fix.patch";
+    #   url = "https://git.archlinux.org/svntogit/community.git/plain/trunk/deepin-control-center-build-fix.patch?h=packages/deepin-control-center";
+    #   sha256 = "09k0vlwwg9zsqhp1y0miagch39hf8s0r2yi98p11gjydkh8nm1cz";
+    # })
     (substituteAll {
       src = ./fix-paths.patch;
       nmcli = "${networkmanager}/bin/nmcli";
-      which = "${which}/bin/which";
       # not packaged
       # dman = "${deepin-manual}/bin/dman";
       inherit tzdata;
@@ -114,14 +123,40 @@ mkDerivation rec {
     patchShebangs translate_generation.sh
     patchShebangs translate_desktop2ts.sh
 
-    fixPath $out /usr dde-control-center-autostart.desktop \
+    fixPath $out /usr \
+      abrecovery/deepin-ab-recovery.desktop \
       com.deepin.dde.ControlCenter.service \
-      src/frame/widgets/utils.h
+      dde-control-center-autostart.desktop \
+      include/widgets/utils.h \
+      src/frame/window/mainwindow.cpp
+
+    fixPath ${tzdata} /usr/share/zoneinfo \
+      src/frame/modules/datetime/timezone_dialog/timezone.cpp
+
+    fixPath ${dde-network-utils} /usr/share/dde-network-utils \
+      src/frame/main.cpp
+
+    fixPath $out /usr/share/dde-control-center/translations \
+      abrecovery/main.cpp \
+      src/dialogs/main.cpp
+
+    substituteInPlace abrecovery/CMakeLists.txt \
+      --replace "DESTINATION /usr/bin" "DESTINATION $out/bin" \
+      --replace "DESTINATION /etc/xdg" "DESTINATION $out/etc/xdg"
 
-    substituteInPlace dde-control-center.desktop \
-      --replace "dbus-send" "${dbus}/bin/dbus-send"
     substituteInPlace com.deepin.controlcenter.addomain.policy \
       --replace "/bin/systemctl" "/run/current-system/sw/bin/systemctl"
+
+    substituteInPlace dde-control-center.desktop \
+      --replace Exec=dde-control-center Exec=$out/bin/dde-control-center
+
+    # remove after they obey -DDISABLE_SYS_UPDATE properly
+    sed -i '/new UpdateModule/d' src/frame/window/mainwindow.cpp
+  '';
+
+  postInstall = ''
+    rm $out/etc/xdg/autostart/deepin-ab-recovery.desktop
+    rmdir $out/etc/xdg/autostart $out/etc/xdg $out/etc
   '';
 
   dontWrapQtApps = true;
diff --git a/pkgs/desktops/deepin/dde-control-center/fix-paths.patch b/pkgs/desktops/deepin/dde-control-center/fix-paths.patch
index 2c6e204d3437..54e42a890233 100644
--- a/pkgs/desktops/deepin/dde-control-center/fix-paths.patch
+++ b/pkgs/desktops/deepin/dde-control-center/fix-paths.patch
@@ -1,5 +1,17 @@
+From d6e868b933b63fc047b541c0ab69e0df02a7bfed Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
+Date: Fri, 12 Jun 2020 11:55:35 -0300
+Subject: [PATCH] fix build paths
+
+---
+ src/frame/frame.cpp                                        | 2 +-
+ src/frame/modules/datetime/timezone_dialog/timezone.cpp    | 2 +-
+ src/frame/window/modules/network/connectionvpneditpage.cpp | 2 +-
+ src/frame/window/modules/network/vpnpage.cpp               | 2 +-
+ 4 files changed, 4 insertions(+), 4 deletions(-)
+
 diff --git a/src/frame/frame.cpp b/src/frame/frame.cpp
-index 90d06f8..7cdad04 100644
+index 90d06f82a..7cdad0453 100644
 --- a/src/frame/frame.cpp
 +++ b/src/frame/frame.cpp
 @@ -375,7 +375,7 @@ void Frame::keyPressEvent(QKeyEvent *e)
@@ -12,7 +24,7 @@ index 90d06f8..7cdad04 100644
      }
  }
 diff --git a/src/frame/modules/datetime/timezone_dialog/timezone.cpp b/src/frame/modules/datetime/timezone_dialog/timezone.cpp
-index 3dd4aad..5f1b363 100644
+index 3dd4aade5..5f1b363da 100644
 --- a/src/frame/modules/datetime/timezone_dialog/timezone.cpp
 +++ b/src/frame/modules/datetime/timezone_dialog/timezone.cpp
 @@ -46,7 +46,7 @@ namespace installer {
@@ -24,11 +36,11 @@ index 3dd4aad..5f1b363 100644
  
  // Absolute path to backward timezone file.
  const char kTimezoneAliasFile[] = "/timezone_alias";
-diff --git a/src/frame/modules/network/connectionvpneditpage.cpp b/src/frame/modules/network/connectionvpneditpage.cpp
-index e292865..95c5a2b 100644
---- a/src/frame/modules/network/connectionvpneditpage.cpp
-+++ b/src/frame/modules/network/connectionvpneditpage.cpp
-@@ -215,7 +215,7 @@ void ConnectionVpnEditPage::exportConnConfig()
+diff --git a/src/frame/window/modules/network/connectionvpneditpage.cpp b/src/frame/window/modules/network/connectionvpneditpage.cpp
+index 6a287d629..7c0e45723 100644
+--- a/src/frame/window/modules/network/connectionvpneditpage.cpp
++++ b/src/frame/window/modules/network/connectionvpneditpage.cpp
+@@ -247,7 +247,7 @@ void ConnectionVpnEditPage::exportConnConfig()
      qDebug() << Q_FUNC_INFO << args;
  
      QProcess p;
@@ -37,11 +49,11 @@ index e292865..95c5a2b 100644
      p.waitForFinished();
      qDebug() << p.readAllStandardOutput();
      qDebug() << p.readAllStandardError();
-diff --git a/src/frame/modules/network/vpnpage.cpp b/src/frame/modules/network/vpnpage.cpp
-index 521a603..450d1a6 100644
---- a/src/frame/modules/network/vpnpage.cpp
-+++ b/src/frame/modules/network/vpnpage.cpp
-@@ -224,7 +224,7 @@ void VpnPage::importVPN()
+diff --git a/src/frame/window/modules/network/vpnpage.cpp b/src/frame/window/modules/network/vpnpage.cpp
+index 1769e50dd..3aa3ccd16 100644
+--- a/src/frame/window/modules/network/vpnpage.cpp
++++ b/src/frame/window/modules/network/vpnpage.cpp
+@@ -336,7 +336,7 @@ void VpnPage::importVPN()
      qDebug() << args;
  
      QProcess p;
@@ -50,16 +62,6 @@ index 521a603..450d1a6 100644
      p.waitForFinished();
      const auto stat = p.exitCode();
      const QString output = p.readAllStandardOutput();
-diff --git a/src/frame/modules/sync/syncworker.cpp b/src/frame/modules/sync/syncworker.cpp
-index 3f929bf..6f240d9 100644
---- a/src/frame/modules/sync/syncworker.cpp
-+++ b/src/frame/modules/sync/syncworker.cpp
-@@ -24,7 +24,7 @@ SyncWorker::SyncWorker(SyncModel *model, QObject *parent)
- 
-     m_model->setSyncIsValid(
-         QProcess::execute(
--            "which", QStringList() << "/usr/lib/deepin-sync-daemon/deepin-sync-daemon") ==
-+            "@which@", QStringList() << "@deepin_sync@/lib/deepin-sync-daemon/deepin-sync-daemon") ==
-             0 &&
-         valueByQSettings<bool>(DCC_CONFIG_FILES, "CloudSync", "AllowCloudSync", false));
- }
+-- 
+2.26.2
+
