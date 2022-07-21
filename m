From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] obs-studio-plugins.nvfbc: normalize name and folder
Date: Thu, 21 Jul 2022 23:05:23 +0000
Message-ID: <182401.patch.4180670cc5d7@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/4180670cc5d7b776301a5a48e7e7735758386cef
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  4 ++-
 .../obs-studio/plugins/nvfbc/default.nix      | 26 +++++++++++++++++++
 .../video/obs-studio/plugins/obs-nvfbc.nix    | 26 -------------------
 3 files changed, 29 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/nvfbc/default.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index c231037277dc..46d32f8c8278 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -18,9 +18,11 @@ rec {
   ndi = libsForQt5.callPackage ./ndi {};
     obs-ndi = ndi; # Alias added 2022-07-21
 
+  nvfbc = callPackage ./nvfbc {};
+    obs-nvfbc = nvfbc; # Alias added 2022-07-21
+
   obs-websocket = libsForQt5.callPackage ./obs-websocket.nix {};
   wlrobs = callPackage ./wlrobs.nix {};
-  obs-nvfbc = callPackage ./obs-nvfbc.nix {};
   obs-pipewire-audio-capture = callPackage ./obs-pipewire-audio-capture.nix {};
   obs-vkcapture = callPackage ./obs-vkcapture.nix {};
 }
diff --git a/pkgs/applications/video/obs-studio/plugins/nvfbc/default.nix b/pkgs/applications/video/obs-studio/plugins/nvfbc/default.nix
new file mode 100644
index 000000000000..4d8ffb831a67
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/nvfbc/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, fetchFromGitLab, meson, ninja, pkg-config
+, obs-studio, libGL, libX11
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-nvfbc";
+  version = "0.0.6";
+
+  src = fetchFromGitLab {
+    owner = "fzwoch";
+    repo = "obs-nvfbc";
+    rev = "v${version}";
+    sha256 = "sha256-WoqtppgIcjE0n9atsvAZrXvBVi2rWCIIFDXTgblQK9I=";
+  };
+
+  nativeBuildInputs = [ meson pkg-config ninja ];
+  buildInputs = [ obs-studio libGL libX11 ];
+
+  meta = with lib; {
+    description = "OBS Studio source plugin for NVIDIA FBC API";
+    homepage = "https://gitlab.com/fzwoch/obs-nvfbc";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ babbaj ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix b/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
deleted file mode 100644
index 4d8ffb831a67..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-nvfbc.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ stdenv, lib, fetchFromGitLab, meson, ninja, pkg-config
-, obs-studio, libGL, libX11
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-nvfbc";
-  version = "0.0.6";
-
-  src = fetchFromGitLab {
-    owner = "fzwoch";
-    repo = "obs-nvfbc";
-    rev = "v${version}";
-    sha256 = "sha256-WoqtppgIcjE0n9atsvAZrXvBVi2rWCIIFDXTgblQK9I=";
-  };
-
-  nativeBuildInputs = [ meson pkg-config ninja ];
-  buildInputs = [ obs-studio libGL libX11 ];
-
-  meta = with lib; {
-    description = "OBS Studio source plugin for NVIDIA FBC API";
-    homepage = "https://gitlab.com/fzwoch/obs-nvfbc";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ babbaj ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
