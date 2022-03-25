From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vokoscreen-ng: 3.0.8 -> 3.1.0
Date: Fri, 25 Mar 2022 20:35:29 +0000
Message-ID: <165785.patch.1ad437593c15@nixpkgs.nixlore.dev>
In-Reply-To: <165785@nixpkgs.nixlore.dev>
References: <165785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165785/commits/1ad437593c1585939bb985ad4e2f2d2be0a6b959
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/vokoscreen-ng/default.nix             |  6 ++++--
 .../linux-support-installation-target.patch     | 17 +++++++----------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
index 1e042461ebd2..3549354ccaa5 100644
--- a/pkgs/applications/video/vokoscreen-ng/default.nix
+++ b/pkgs/applications/video/vokoscreen-ng/default.nix
@@ -6,6 +6,7 @@
 , qttools
 , gstreamer
 , libX11
+, wayland
 , pulseaudio
 , qtbase
 , qtmultimedia
@@ -19,13 +20,13 @@
 mkDerivation rec {
 
   pname = "vokoscreen-ng";
-  version = "3.0.8";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "vkohaupt";
     repo = "vokoscreenNG";
     rev = version;
-    sha256 = "1302663hyp2xxhaavhfky24a2p9gz23i3rykmrc6c1n23h24snri";
+    sha256 = "sha256-DIZ50JJhLFgPdBKhGCM5JPxz2hiWNGYVqtzY8/omq/s=";
   };
 
   patches = [
@@ -40,6 +41,7 @@ mkDerivation rec {
   buildInputs = [
     gstreamer
     libX11
+    wayland
     pulseaudio
     qtbase
     qtmultimedia
diff --git a/pkgs/applications/video/vokoscreen-ng/linux-support-installation-target.patch b/pkgs/applications/video/vokoscreen-ng/linux-support-installation-target.patch
index 4f1b63c342d8..059d6a1c0643 100644
--- a/pkgs/applications/video/vokoscreen-ng/linux-support-installation-target.patch
+++ b/pkgs/applications/video/vokoscreen-ng/linux-support-installation-target.patch
@@ -1,9 +1,8 @@
-Seulement dans b: patch.patch
-Seulement dans b: ..rej
-diff --color -ur a/src/vokoscreenNG.pro b/src/vokoscreenNG.pro
---- a/src/vokoscreenNG.pro	2021-02-03 15:00:57.377401016 +0100
-+++ b/src/vokoscreenNG.pro	2021-02-03 15:09:18.141905863 +0100
-@@ -160,7 +160,32 @@
+diff --git a/src/vokoscreenNG.pro b/src/vokoscreenNG.pro
+index d43ed30..4e45448 100644
+--- a/src/vokoscreenNG.pro
++++ b/src/vokoscreenNG.pro
+@@ -153,6 +153,31 @@ include(version/version.pri)
  # systrayAlternative
  include(systrayAlternative/systrayAlternative.pri)
  
@@ -31,10 +30,8 @@ diff --color -ur a/src/vokoscreenNG.pro b/src/vokoscreenNG.pro
 +
 +  INSTALLS += target icon desktop appdata
 +}
++
  # ciscoOpenh264
  win32:include(ciscoOpenh264/ciscoOpenh264.pri)
  
--unix:include(wayland/wayland.pri)
-\ Pas de fin de ligne à la fin du fichier
-+unix:include(wayland/wayland.pri)
-+
+
