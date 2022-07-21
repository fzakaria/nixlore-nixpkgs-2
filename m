From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] obs-studio-plugins.looking-glass: normalized name and folder
Date: Thu, 21 Jul 2022 23:05:19 +0000
Message-ID: <182401.patch.ef4940ba155f@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/ef4940ba155f762faa9b3711764272f3208e89b8
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  4 ++-
 .../obs-studio/plugins/looking-glass-obs.nix  | 29 -------------------
 .../plugins/looking-glass/default.nix         | 29 +++++++++++++++++++
 3 files changed, 32 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/looking-glass/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 01ab170d7dd2..8e04d857ac50 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -6,12 +6,14 @@ rec {
   gstreamer = callPackage ./gstreamer {};
     obs-gstreamer = gstreamer; # Alias added 2022-07-21
 
+  looking-glass = callPackage ./looking-glass {};
+    looking-glass-obs = looking-glass; # Alias added 2022-07-21
+
   obs-move-transition = callPackage ./obs-move-transition.nix {};
   obs-multi-rtmp = libsForQt5.callPackage ./obs-multi-rtmp.nix {};
   obs-ndi = libsForQt5.callPackage ./obs-ndi.nix {};
   obs-websocket = libsForQt5.callPackage ./obs-websocket.nix {};
   wlrobs = callPackage ./wlrobs.nix {};
-  looking-glass-obs = callPackage ./looking-glass-obs.nix {};
   obs-nvfbc = callPackage ./obs-nvfbc.nix {};
   obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix {};
   obs-vkcapture = callPackage ./obs-vkcapture.nix {};
diff --git a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
deleted file mode 100644
index 1dbfef2a8649..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libbfd, SDL2, obs-studio
-, looking-glass-client }:
-
-stdenv.mkDerivation {
-  pname = "looking-glass-obs";
-  version = looking-glass-client.version;
-
-  src = looking-glass-client.src;
-
-  sourceRoot = "source/obs";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio libbfd SDL2 ];
-
-  NIX_CFLAGS_COMPILE = "-mavx";
-
-  installPhase = ''
-    mkdir -p $out/lib/obs-plugins/
-    mv liblooking-glass-obs.so $out/lib/obs-plugins/
-  '';
-
-  meta = with lib; {
-    description = "Plugin for OBS Studio for efficient capturing of looking-glass";
-    homepage = "https://looking-glass.io/docs/stable/obs/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ babbaj ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/looking-glass/default.nix b/pkgs/applications/video/obs-studio/plugins/looking-glass/default.nix
new file mode 100644
index 000000000000..1dbfef2a8649
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/looking-glass/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, cmake, libbfd, SDL2, obs-studio
+, looking-glass-client }:
+
+stdenv.mkDerivation {
+  pname = "looking-glass-obs";
+  version = looking-glass-client.version;
+
+  src = looking-glass-client.src;
+
+  sourceRoot = "source/obs";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio libbfd SDL2 ];
+
+  NIX_CFLAGS_COMPILE = "-mavx";
+
+  installPhase = ''
+    mkdir -p $out/lib/obs-plugins/
+    mv liblooking-glass-obs.so $out/lib/obs-plugins/
+  '';
+
+  meta = with lib; {
+    description = "Plugin for OBS Studio for efficient capturing of looking-glass";
+    homepage = "https://looking-glass.io/docs/stable/obs/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ babbaj ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
