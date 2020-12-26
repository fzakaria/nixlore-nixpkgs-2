From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/40] kpmcore: move from libraries to kde-applications (to reuse script for fetching source and sha256)
Date: Sat, 26 Dec 2020 21:04:24 +0000
Message-ID: <107666.patch.ba87e1a12582@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/ba87e1a125822c878910a774a229a3e03fde8729
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/default.nix             |  1 +
 .../0001-Fix-polkit-action-installation.patch | 25 ++++++++++++
 pkgs/applications/kde/kpmcore/default.nix     | 40 +++++++++++++++++++
 .../development/libraries/kpmcore/default.nix | 34 ----------------
 pkgs/top-level/all-packages.nix               |  6 +--
 5 files changed, 68 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/applications/kde/kpmcore/0001-Fix-polkit-action-installation.patch
 create mode 100644 pkgs/applications/kde/kpmcore/default.nix
 delete mode 100644 pkgs/development/libraries/kpmcore/default.nix

diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index f60ac76653d1..f5c299039412 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -164,6 +164,7 @@ let
       ksquares = callPackage ./ksquares.nix {};
       kqtquickcharts = callPackage ./kqtquickcharts.nix {};
       kpkpass = callPackage ./kpkpass.nix {};
+      kpmcore = callPackage ./kpmcore {};
       kreversi = callPackage ./kreversi.nix {};
       krdc = callPackage ./krdc.nix {};
       krfb = callPackage ./krfb.nix {};
diff --git a/pkgs/applications/kde/kpmcore/0001-Fix-polkit-action-installation.patch b/pkgs/applications/kde/kpmcore/0001-Fix-polkit-action-installation.patch
new file mode 100644
index 000000000000..4836f9dc11ff
--- /dev/null
+++ b/pkgs/applications/kde/kpmcore/0001-Fix-polkit-action-installation.patch
@@ -0,0 +1,25 @@
+From db6760c580ff04b70e344b3c4779c66ed1681f40 Mon Sep 17 00:00:00 2001
+From: Andreas <hamburger1984@gmail.com>
+Date: Fri, 25 Dec 2020 23:16:09 +0100
+Subject: [PATCH] Fix polkit action installation
+
+---
+ src/util/CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/util/CMakeLists.txt b/src/util/CMakeLists.txt
+index fcd4721..0303ae8 100644
+--- a/src/util/CMakeLists.txt
++++ b/src/util/CMakeLists.txt
+@@ -59,7 +59,7 @@ target_link_libraries(kpmcore_externalcommand
+ install(TARGETS kpmcore_externalcommand DESTINATION ${KDE_INSTALL_LIBEXECDIR})
+ install( FILES util/org.kde.kpmcore.helperinterface.conf DESTINATION ${KDE_INSTALL_DBUSDIR}/system.d )
+ 
+-kauth_install_actions(org.kde.kpmcore.externalcommand util/org.kde.kpmcore.externalcommand.actions)
++kauth_install_actions(org.kde.kpmcore.externalcommand ${CMAKE_CURRENT_SOURCE_DIR}/util/org.kde.kpmcore.externalcommand.actions)
+ ecm_install_configured_files(
+     INPUT util/org.kde.kpmcore.helperinterface.service.in
+     DESTINATION ${KDE_INSTALL_DBUSDIR}/system-services
+-- 
+2.29.2
+
diff --git a/pkgs/applications/kde/kpmcore/default.nix b/pkgs/applications/kde/kpmcore/default.nix
new file mode 100644
index 000000000000..e5f4f72611a5
--- /dev/null
+++ b/pkgs/applications/kde/kpmcore/default.nix
@@ -0,0 +1,40 @@
+{
+  mkDerivation, lib,
+  extra-cmake-modules,
+  qtbase, kio, polkit-qt,
+  libatasmart, parted,
+  util-linux
+}:
+
+mkDerivation {
+  name = "kpmcore";
+  buildInputs = [
+    qtbase
+    libatasmart
+    parted # we only need the library
+
+    kio
+    polkit-qt
+
+    util-linux # needs blkid (note that this is not provided by util-linux-compat)
+  ];
+
+  #patches = [
+  #  ./0001-Fix-polkit-action-installation.patch
+  #];
+  #POLKIT_ACTION_DIR = "${placeholder "out"}/share/polkit-1/actions";
+  #POLKITQT-1_POLICY_FILES_INSTALL_DIR = "$(out)/share/polkit-1/actions";
+
+  postPatch = ''
+    sed -i "s|\''${POLKITQT-1_POLICY_FILES_INSTALL_DIR}|''${out}/share/polkit-1/actions|" src/util/CMakeLists.txt
+  '';
+
+  #outputs = [ "out" "dev" ];
+  nativeBuildInputs = [ extra-cmake-modules ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    # The build requires at least Qt 5.14.
+    broken = lib.versionOlder qtbase.version "5.14";
+  };
+}
diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
deleted file mode 100644
index 1c00b6be2f20..000000000000
--- a/pkgs/development/libraries/kpmcore/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv, lib, fetchurl, extra-cmake-modules
-, qtbase, kio
-, libatasmart, parted
-, util-linux }:
-
-stdenv.mkDerivation rec {
-  pname = "kpmcore";
-  version = "3.3.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/${version}/src/${pname}-${version}.tar.xz";
-    sha256 = "0s6v0jfrhjg31ri5p6h9n4w29jvasf5dj954j3vfpzl91lygmmmq";
-  };
-
-  buildInputs = [
-    qtbase
-    libatasmart
-    parted # we only need the library
-
-    kio
-
-    util-linux # needs blkid (note that this is not provided by util-linux-compat)
-  ];
-
-  nativeBuildInputs = [ extra-cmake-modules ];
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    # The build requires at least Qt 5.14:
-    broken = lib.versionOlder qtbase.version "5.14";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae76a076a99c..dc62d9a9bab4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15690,8 +15690,8 @@ in
       kdenlive kdf kdialog kdiamond keditbookmarks kfind kfloppy kget kgpg khelpcenter
       kig kigo killbots kitinerary kleopatra klettres klines kmag kmail kmines kmix kmplot
       knavalbattle knetwalk knights kollision kolourpaint kompare konsole kontact korganizer
-      kpkpass krdc kreversi krfb kshisen ksquares ksystemlog kteatime ktimer ktouch kturtle
-      kwalletmanager kwave marble minuet okular picmi spectacle yakuake
+      kpkpass kpmcore krdc kreversi krfb kshisen ksquares ksystemlog kteatime ktimer ktouch
+      kturtle kwalletmanager kwave marble minuet okular picmi spectacle yakuake
     ;
 
     ### LIBRARIES
@@ -15760,8 +15760,6 @@ in
 
     libqtav = callPackage ../development/libraries/libqtav { };
 
-    kpmcore = callPackage ../development/libraries/kpmcore { };
-
     mlt = callPackage ../development/libraries/mlt/qt-5.nix { };
 
     openbr = callPackage ../development/libraries/openbr { };
