From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lumina.lumina: add code specific to NixOS
Date: Wed, 12 Jan 2022 13:18:26 +0000
Message-ID: <154757.patch.20abf554c5aa@nixpkgs.nixlore.dev>
In-Reply-To: <154757@nixpkgs.nixlore.dev>
References: <154757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154757/commits/20abf554c5aa1920baebe76ed82f166f48c243eb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lumina/default.nix              |  2 +-
 .../lumina/lumina/LuminaOS-NixOS.cpp.patch    | 26 -----------
 pkgs/desktops/lumina/lumina/default.nix       | 44 +++++++++++++++----
 3 files changed, 37 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/desktops/lumina/lumina/LuminaOS-NixOS.cpp.patch

diff --git a/pkgs/desktops/lumina/default.nix b/pkgs/desktops/lumina/default.nix
index 10e75eea38f0..95877f0c8e09 100644
--- a/pkgs/desktops/lumina/default.nix
+++ b/pkgs/desktops/lumina/default.nix
@@ -3,7 +3,7 @@
 let
   packages = self: with self; {
 
-    lumina = callPackage ./lumina { };
+    lumina = callPackage ./lumina { inherit (pkgs.lxqt) pavucontrol-qt; };
     lumina-calculator = callPackage ./lumina-calculator { };
     lumina-pdf = callPackage ./lumina-pdf { };
 
diff --git a/pkgs/desktops/lumina/lumina/LuminaOS-NixOS.cpp.patch b/pkgs/desktops/lumina/lumina/LuminaOS-NixOS.cpp.patch
deleted file mode 100644
index 6ddd9c76591b..000000000000
--- a/pkgs/desktops/lumina/lumina/LuminaOS-NixOS.cpp.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src-qt5/core/libLumina/LuminaOS-NixOS.cpp b/src-qt5/core/libLumina/LuminaOS-NixOS.cpp
-index b92d1b0..441b1bf 100644
---- a/src-qt5/core/libLumina/LuminaOS-NixOS.cpp
-+++ b/src-qt5/core/libLumina/LuminaOS-NixOS.cpp
-@@ -13,17 +13,17 @@
- //can't read xbrightness settings - assume invalid until set
- static int screenbrightness = -1;
- 
--QString LOS::OSName(){ return "Gentoo Linux"; }
-+QString LOS::OSName(){ return "NixOS"; }
- 
- //OS-specific prefix(s)
- // NOTE: PREFIX, L_ETCDIR, L_SHAREDIR are defined in the OS-detect.pri project file and passed in
- QString LOS::LuminaShare(){ return (L_SHAREDIR+"/lumina-desktop/"); } //Install dir for Lumina share files
--QString LOS::AppPrefix(){ return "/usr/"; } //Prefix for applications
--QString LOS::SysPrefix(){ return "/"; } //Prefix for system
-+QString LOS::AppPrefix(){ return PREFIX+"/usr"; } //Prefix for applications
-+QString LOS::SysPrefix(){ return PREFIX; } //Prefix for system
- 
- //OS-specific application shortcuts (*.desktop files)
- QString LOS::ControlPanelShortcut(){ return ""; } //system control panel
--QString LOS::AppStoreShortcut(){ return LOS::AppPrefix() + "/share/applications/porthole.desktop"; } //graphical app/pkg manager
-+QString LOS::AppStoreShortcut(){ return ""; } //graphical app/pkg manager
- //OS-specific RSS feeds (Format: QStringList[ <name>::::<url> ]; )
- QStringList LOS::RSSFeeds(){ return QStringList(); } 
- 
diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index 54a39ded409a..c4c208a2c020 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -1,19 +1,29 @@
 { lib
 , mkDerivation
 , fetchFromGitHub
+, fetchpatch
+, substituteAll
+, acpi
+, alsa-utils
+, brightnessctl
+, coreutils
+, dbus
 , fluxbox
 , hicolor-icon-theme
 , libarchive
 , numlockx
+, pavucontrol-qt
+, procps
 , qmake
 , qtbase
 , qtmultimedia
 , qtsvg
 , qttools
 , qtx11extras
+, sysstat
+, wrapGAppsHook
 , xorg
 , xscreensaver
-, wrapGAppsHook
 }:
 
 mkDerivation rec {
@@ -34,14 +44,22 @@ mkDerivation rec {
   ];
 
   buildInputs = [
+    acpi
+    alsa-utils
+    brightnessctl
+    coreutils
+    dbus
     fluxbox # window manager for Lumina DE
     hicolor-icon-theme
     libarchive # make `bsdtar` available for lumina-archiver
     numlockx # required for changing state of numlock at login
+    pavucontrol-qt
+    procps
     qtbase
     qtmultimedia
     qtsvg
     qtx11extras
+    sysstat
     xorg.libXcursor
     xorg.libXdamage
     xorg.libxcb
@@ -53,16 +71,26 @@ mkDerivation rec {
   dontDropIconThemeCache = true;
 
   patches = [
-    ./LuminaOS-NixOS.cpp.patch
+    (fetchpatch {
+      name = "Add-LuminaOS-NixOS.cpp.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/lumina-desktop/lumina/pull/802.patch";
+      sha256 = "sha256-YgTKEvlWd3Ys9IUxcXqvrfV258mXTW/MRhWLj8pP23o=";
+    })
   ];
 
-  prePatch = ''
-    # Copy Gentoo setup as NixOS setup and then patch it
-    # TODO: write a complete NixOS setup?
-    cp -a src-qt5/core/libLumina/LuminaOS-Gentoo.cpp src-qt5/core/libLumina/LuminaOS-NixOS.cpp
-  '';
-
   postPatch = ''
+    # Fix file paths in NixOS distribution specific source code
+    acpi="${acpi}/bin/acpi" \
+      amixer="${alsa-utils}/bin/amixer" \
+      brightnessctl="${brightnessctl}/bin/brightnessctl" \
+      dbus_send="${dbus}/bin/dbus-send" \
+      df="${coreutils}/bin/df" \
+      iostat="${sysstat}/bin/iostat" \
+      md5sum="${coreutils}/bin/md5sum" \
+      pavucontrol_qt="${pavucontrol-qt}/bin/pavucontrol-qt" \
+      top="${procps}/bin/top" \
+      substituteAllInPlace {port-files/NixOS,src-qt5/core/libLumina}/LuminaOS-NixOS.cpp
+
     # Avoid absolute path on sessdir
     substituteInPlace src-qt5/OS-detect.pri \
       --replace L_SESSDIR=/usr/share/xsessions '#L_SESSDIR=/usr/share/xsessions'
