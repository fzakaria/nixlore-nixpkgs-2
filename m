From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jamesdsp: init at 2.3
Date: Sun, 09 Jan 2022 16:30:57 +0000
Message-ID: <154158.patch.148590bfd5bd@nixpkgs.nixlore.dev>
In-Reply-To: <154158@nixpkgs.nixlore.dev>
References: <154158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154158/commits/148590bfd5bdf2032ac59c3e690b5f2ed0de0f54
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Make-project-work-on-nix.patch       | 25 ++++++++
 pkgs/applications/audio/jamesdsp/default.nix  | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 88 insertions(+)
 create mode 100644 pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch
 create mode 100644 pkgs/applications/audio/jamesdsp/default.nix

diff --git a/pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch b/pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch
new file mode 100644
index 000000000000..41c43a259d08
--- /dev/null
+++ b/pkgs/applications/audio/jamesdsp/0001-Make-project-work-on-nix.patch
@@ -0,0 +1,25 @@
+From a5ba2ae3355a2b7a3f21c4a9469e52e13392395c Mon Sep 17 00:00:00 2001
+From: Pasquale <p3dimaria@hotmail.it>
+Date: Sun, 9 Jan 2022 17:18:34 +0100
+Subject: [PATCH] Make project work on nix
+
+---
+ src/src.pro | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/src.pro b/src/src.pro
+index 54466ee..cd4cb33 100644
+--- a/src/src.pro
++++ b/src/src.pro
+@@ -13,7 +13,7 @@ TEMPLATE = app
+ 
+ USE_PULSEAUDIO: DEFINES += USE_PULSEAUDIO
+ 
+-DEFINES += APP_VERSION=$$system(git describe --tags --long --always)
++DEFINES += APP_VERSION=AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
+ DEFINES += JDSP_VERSION=4.1.0
+ 
+ include(../3rdparty/3rdparty.pri)
+-- 
+2.33.1
+
diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
new file mode 100644
index 000000000000..62ec50b19f22
--- /dev/null
+++ b/pkgs/applications/audio/jamesdsp/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, mkDerivation
+, fetchFromGitHub
+, pipewire
+, qtsvg
+, glibmm
+, libspatialaudio
+, qmake
+, git
+, makeDesktopItem
+, pkg-config
+, libarchive
+}:
+
+mkDerivation rec{
+  pname = "jamesdsp";
+  version = "2.3";
+  src = fetchFromGitHub rec{
+    owner = "Audio4Linux";
+    repo = "JDSP4Linux";
+    fetchSubmodules = true;
+    rev = version;
+    hash = "sha256-Hkzurr+s+vvSyOMCYH9kHI+nIm6mL9yORGNzY2FXslc=";
+  };
+
+  patches = [ ./0001-Make-project-work-on-nix.patch ];
+  nativeBuildInputs = [ qmake pkg-config ];
+  buildInputs = [ glibmm libarchive pipewire ];
+
+  propagatedBuildInput = [
+    qtsvg
+    pipewire
+    glibmm
+    libspatialaudio
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jamesdsp.desktop";
+      desktopName = "JamesDSP";
+      genericName = "Audio effects processor";
+      exec = "jamesdsp";
+      icon = "jamesdsp";
+      comment = "JamesDSP for Linux";
+      categories = "AudioVideo;Audio";
+      startupNotify = false;
+      terminal = false;
+      type = "Application";
+      extraDesktopEntries = {
+        Keywords = "equalizer;audio;effect";
+      };
+    })
+  ];
+
+  meta = with lib;{
+    description = "An audio effect processor for PipeWire clients";
+    homepage = "https://github.com/Audio4Linux/JDSP4Linux";
+    license = licenses.gpl3Only;
+    mantainer = with mantainers;[ pasqui23 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e1fb8216d4b..42727c5026ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6803,6 +6803,8 @@ with pkgs;
 
   jadx = callPackage ../tools/security/jadx { };
 
+  jamesdsp = libsForQt5.callPackage ../applications/audio/jamesdsp/default.nix { };
+
   jazzy = callPackage ../development/tools/jazzy { };
 
   jc = with python3Packages; toPythonApplication jc;
