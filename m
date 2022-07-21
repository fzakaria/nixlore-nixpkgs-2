From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] obs-studio-plugins.vkcapture: normalize name and folder
Date: Thu, 21 Jul 2022 23:05:26 +0000
Message-ID: <182401.patch.c09e02248eab@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/c09e02248eabd7468261aa23e5021999fd893373
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  4 ++-
 .../obs-studio/plugins/obs-vkcapture.nix      | 35 -------------------
 .../obs-studio/plugins/vkcapture/default.nix  | 35 +++++++++++++++++++
 3 files changed, 38 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/vkcapture/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 440d58a46007..035ab79f58a0 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -24,9 +24,11 @@ rec {
   pipewire-audio-capture = callPackage ./pipewire-audio-capture {};
     obs-pipewire-audio-capture = pipewire-audio-capture; # Alias added 2022-07-21
 
+  vkcapture = callPackage ./vkcapture {};
+    obs-vkcapture = vkcapture; # Alias added 2022-07-21
+
   websocket = libsForQt5.callPackage ./websocket {};
     obs-websocket = websocket; # Alias added 2022-07-21
 
   wlrobs = callPackage ./wlrobs.nix {};
-  obs-vkcapture = callPackage ./obs-vkcapture.nix {};
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
deleted file mode 100644
index 411945a45f92..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, ninja
-, wayland
-, obs-studio
-, libX11
-, vulkan-headers
-, vulkan-loader
-, libGL
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-vkcapture";
-  version = "1.1.4";
-
-  src = fetchFromGitHub {
-    owner = "nowrep";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-jY78+sfAd62YnCssosLOLfxmdL6zkTEoeE58bQpswG4=";
-  };
-
-  nativeBuildInputs = [ cmake ninja ];
-  buildInputs = [ libGL libX11 obs-studio vulkan-headers vulkan-loader wayland ];
-
-  meta = with lib; {
-    description = "OBS Linux Vulkan/OpenGL game capture";
-    homepage = "https://github.com/nowrep/obs-vkcapture";
-    maintainers = with maintainers; [ atila ];
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/vkcapture/default.nix b/pkgs/applications/video/obs-studio/plugins/vkcapture/default.nix
new file mode 100644
index 000000000000..411945a45f92
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/vkcapture/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, ninja
+, wayland
+, obs-studio
+, libX11
+, vulkan-headers
+, vulkan-loader
+, libGL
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-vkcapture";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "nowrep";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-jY78+sfAd62YnCssosLOLfxmdL6zkTEoeE58bQpswG4=";
+  };
+
+  nativeBuildInputs = [ cmake ninja ];
+  buildInputs = [ libGL libX11 obs-studio vulkan-headers vulkan-loader wayland ];
+
+  meta = with lib; {
+    description = "OBS Linux Vulkan/OpenGL game capture";
+    homepage = "https://github.com/nowrep/obs-vkcapture";
+    maintainers = with maintainers; [ atila ];
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+  };
+}
