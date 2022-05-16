From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] plasma/mobile-gear: fix apps, include qtmpris in plasma-dialer
Date: Mon, 16 May 2022 12:56:58 +0000
Message-ID: <173264.patch.03ff8c5a1b26@nixpkgs.nixlore.dev>
In-Reply-To: <173264@nixpkgs.nixlore.dev>
References: <173264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173264/commits/03ff8c5a1b2691f1b845952b4aa0c73c9be82d20
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/plasma-mobile/audiotube.nix       | 13 ++-----------
 pkgs/applications/plasma-mobile/kasts.nix           |  6 ++++++
 pkgs/applications/plasma-mobile/krecorder.nix       |  2 ++
 pkgs/applications/plasma-mobile/ktrip.nix           |  9 +++++++++
 pkgs/applications/plasma-mobile/plasma-dialer.nix   |  6 ++++++
 pkgs/applications/plasma-mobile/plasma-settings.nix |  4 ++++
 pkgs/applications/plasma-mobile/spacebar.nix        |  6 ++++++
 7 files changed, 35 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/plasma-mobile/audiotube.nix b/pkgs/applications/plasma-mobile/audiotube.nix
index 1a1dedc7b426..1821fccb30c7 100644
--- a/pkgs/applications/plasma-mobile/audiotube.nix
+++ b/pkgs/applications/plasma-mobile/audiotube.nix
@@ -1,6 +1,5 @@
 { lib
 , mkDerivation
-, fetchpatch
 
 , extra-cmake-modules
 
@@ -11,19 +10,12 @@
 , qtmultimedia
 , qtquickcontrols2
 , python3Packages
+, yt-dlp
 }:
 
 mkDerivation rec {
   pname = "audiotube";
 
-  patches = [
-    # Fix compatibility with ytmusicapi 0.19.1
-    (fetchpatch {
-      url = "https://invent.kde.org/plasma-mobile/audiotube/-/commit/734caa02805988200f923b88d1590b3f7dac8ac2.patch";
-      sha256 = "0zq4f0w84dv0630bpvmqkfmhxbvibr2fxhzy6d2mnf098028gzyd";
-    })
-  ];
-
   nativeBuildInputs = [
     extra-cmake-modules
     python3Packages.wrapPython
@@ -37,12 +29,11 @@ mkDerivation rec {
     kirigami2
     qtmultimedia
     qtquickcontrols2
-    python3Packages.youtube-dl
     python3Packages.ytmusicapi
+    yt-dlp
   ];
 
   pythonPath = [
-    python3Packages.youtube-dl
     python3Packages.ytmusicapi
   ];
 
diff --git a/pkgs/applications/plasma-mobile/kasts.nix b/pkgs/applications/plasma-mobile/kasts.nix
index 370cba7e2ea8..0e518575e904 100644
--- a/pkgs/applications/plasma-mobile/kasts.nix
+++ b/pkgs/applications/plasma-mobile/kasts.nix
@@ -6,6 +6,7 @@
 , wrapGAppsHook
 
 , gst_all_1
+, taglib
 , kconfig
 , kcoreaddons
 , ki18n
@@ -13,6 +14,8 @@
 , qtmultimedia
 , qtquickcontrols2
 , syndication
+, qtkeychain
+, networkmanager-qt
 }:
 
 let
@@ -32,6 +35,7 @@ mkDerivation rec {
     gst-plugins-base
     gst-plugins-good
     gstreamer
+    taglib
 
     kconfig
     kcoreaddons
@@ -40,6 +44,8 @@ mkDerivation rec {
     qtquickcontrols2
     qtmultimedia
     syndication
+    qtkeychain
+    networkmanager-qt
   ];
 
   preFixup = ''
diff --git a/pkgs/applications/plasma-mobile/krecorder.nix b/pkgs/applications/plasma-mobile/krecorder.nix
index c41413be8842..26de22268018 100644
--- a/pkgs/applications/plasma-mobile/krecorder.nix
+++ b/pkgs/applications/plasma-mobile/krecorder.nix
@@ -9,6 +9,7 @@
 , kirigami2
 , qtmultimedia
 , qtquickcontrols2
+, kcoreaddons
 }:
 
 mkDerivation rec {
@@ -25,6 +26,7 @@ mkDerivation rec {
     kirigami2
     qtmultimedia
     qtquickcontrols2
+    kcoreaddons
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/plasma-mobile/ktrip.nix b/pkgs/applications/plasma-mobile/ktrip.nix
index 5377dd106586..d4ef37968dfb 100644
--- a/pkgs/applications/plasma-mobile/ktrip.nix
+++ b/pkgs/applications/plasma-mobile/ktrip.nix
@@ -1,5 +1,6 @@
 { lib
 , mkDerivation
+, fetchpatch
 
 , cmake
 , extra-cmake-modules
@@ -24,6 +25,14 @@ mkDerivation rec {
     extra-cmake-modules
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "fix-kf5-build.patch";
+      url = "https://invent.kde.org/utilities/ktrip/commit/3459a376ca1a3df629d97676cdf2e9fcebb5eccb.patch";
+      sha256 = "sha256-f1B9o3jCHvrMebN0voDxcsM57DGrCqYE15IEI++LGQU=";
+    })
+  ];
+
   buildInputs = [
     kconfig
     kcontacts
diff --git a/pkgs/applications/plasma-mobile/plasma-dialer.nix b/pkgs/applications/plasma-mobile/plasma-dialer.nix
index eb71c497084c..0db25cc5ea87 100644
--- a/pkgs/applications/plasma-mobile/plasma-dialer.nix
+++ b/pkgs/applications/plasma-mobile/plasma-dialer.nix
@@ -18,6 +18,9 @@
 , pulseaudio-qt
 , qtquickcontrols2
 , telepathy
+, modemmanager-qt
+, qtfeedback
+, qtmpris
 }:
 
 mkDerivation rec {
@@ -43,6 +46,9 @@ mkDerivation rec {
     pulseaudio-qt
     qtquickcontrols2
     telepathy
+    modemmanager-qt
+    qtfeedback
+    qtmpris
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/plasma-mobile/plasma-settings.nix b/pkgs/applications/plasma-mobile/plasma-settings.nix
index bcd04dadca22..a9fea243b4e0 100644
--- a/pkgs/applications/plasma-mobile/plasma-settings.nix
+++ b/pkgs/applications/plasma-mobile/plasma-settings.nix
@@ -12,6 +12,8 @@
 , ki18n
 , kitemmodels
 , plasma-framework
+, networkmanager-qt
+, modemmanager-qt
 }:
 
 mkDerivation rec {
@@ -30,6 +32,8 @@ mkDerivation rec {
     ki18n
     kitemmodels
     plasma-framework
+    networkmanager-qt
+    modemmanager-qt
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/plasma-mobile/spacebar.nix b/pkgs/applications/plasma-mobile/spacebar.nix
index 8d5665501086..9908aaa06344 100644
--- a/pkgs/applications/plasma-mobile/spacebar.nix
+++ b/pkgs/applications/plasma-mobile/spacebar.nix
@@ -13,6 +13,9 @@
 , libqofono
 , protobuf
 , telepathy
+, modemmanager-qt
+, qtquickcontrols2
+, qcoro
 }:
 
 mkDerivation rec {
@@ -33,6 +36,9 @@ mkDerivation rec {
     libqofono
     protobuf # Needed by libphonenumber
     telepathy
+    modemmanager-qt
+    qtquickcontrols2
+    qcoro
   ];
 
   meta = with lib; {
