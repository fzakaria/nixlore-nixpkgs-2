From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jdsp: added PREFIX patch
Date: Sun, 09 Jan 2022 16:30:58 +0000
Message-ID: <154158.patch.e8b502fc7250@nixpkgs.nixlore.dev>
In-Reply-To: <154158@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158/commits/e8b502fc7250ce675a3978434421b6015175b748
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Make-project-work-on-nix.patch       | 25 -------------------
 pkgs/applications/audio/jamesdsp/default.nix  | 25 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 15 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch

diff --git a/pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch b/pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch
deleted file mode 100644
index 41c43a259d08..000000000000
--- a/pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From a5ba2ae3355a2b7a3f21c4a9469e52e13392395c Mon Sep 17 00:00:00 2001
-From: Pasquale <p3dimaria@hotmail.it>
-Date: Sun, 9 Jan 2022 17:18:34 +0100
-Subject: [PATCH] Make project work on nix
-
----
- src/src.pro | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/src.pro b/src/src.pro
-index 54466ee..cd4cb33 100644
---- a/src/src.pro
-+++ b/src/src.pro
-@@ -13,7 +13,7 @@ TEMPLATE = app
- 
- USE_PULSEAUDIO: DEFINES += USE_PULSEAUDIO
- 
--DEFINES += APP_VERSION=$$system(git describe --tags --long --always)
-+DEFINES += APP_VERSION=AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
- DEFINES += JDSP_VERSION=4.1.0
- 
- include(../3rdparty/3rdparty.pri)
--- 
-2.33.1
-
diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
index 62ec50b19f22..b4d4a02878d3 100644
--- a/pkgs/applications/audio/jamesdsp/default.nix
+++ b/pkgs/applications/audio/jamesdsp/default.nix
@@ -2,14 +2,12 @@
 , mkDerivation
 , fetchFromGitHub
 , pipewire
-, qtsvg
 , glibmm
-, libspatialaudio
 , qmake
-, git
 , makeDesktopItem
 , pkg-config
 , libarchive
+, fetchpatch
 }:
 
 mkDerivation rec{
@@ -23,15 +21,19 @@ mkDerivation rec{
     hash = "sha256-Hkzurr+s+vvSyOMCYH9kHI+nIm6mL9yORGNzY2FXslc=";
   };
 
-  patches = [ ./0001-Make-project-work-on-nix.patch ];
-  nativeBuildInputs = [ qmake pkg-config ];
-  buildInputs = [ glibmm libarchive pipewire ];
+  patches = [
+    # fixing /usr install assumption, remove on version bump
+    (fetchpatch {
+      url = "https://github.com/Audio4Linux/JDSP4Linux/commit/003c9e9fc426f83e269aed6e05be3ed55273931a.patch";
+      hash = "sha256-crll/a7C9pUq9eL5diq8/YgC5bNC6SrdijZEBxZpJ8E=";
+    })
+  ];
 
-  propagatedBuildInput = [
-    qtsvg
-    pipewire
+  nativeBuildInputs = [ qmake pkg-config ];
+  buildInputs = [
     glibmm
-    libspatialaudio
+    libarchive
+    pipewire
   ];
 
   desktopItems = [
@@ -56,6 +58,7 @@ mkDerivation rec{
     description = "An audio effect processor for PipeWire clients";
     homepage = "https://github.com/Audio4Linux/JDSP4Linux";
     license = licenses.gpl3Only;
-    mantainer = with mantainers;[ pasqui23 ];
+    maintainers = with maintainers;[ pasqui23 ];
+    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42727c5026ef..7849582cb9b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6803,7 +6803,7 @@ with pkgs;
 
   jadx = callPackage ../tools/security/jadx { };
 
-  jamesdsp = libsForQt5.callPackage ../applications/audio/jamesdsp/default.nix { };
+  jamesdsp = libsForQt5.callPackage ../applications/audio/jamesdsp { };
 
   jazzy = callPackage ../development/tools/jazzy { };
 
