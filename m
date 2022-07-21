From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] obs-studio-plugins.gstreamer: normalized name and folder
Date: Thu, 21 Jul 2022 23:05:18 +0000
Message-ID: <182401.patch.a6ebda87e37d@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401/commits/a6ebda87e37dea20815a811a4570de4d0fd12aa8
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  8 +++--
 .../obs-studio/plugins/gstreamer/default.nix  | 32 +++++++++++++++++++
 .../obs-studio/plugins/obs-gstreamer.nix      | 32 -------------------
 3 files changed, 38 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/gstreamer/default.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 9b46ae4de357..01ab170d7dd2 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -1,7 +1,11 @@
 { callPackage, libsForQt5 }:
 
-{
-  obs-gstreamer = callPackage ./obs-gstreamer.nix {};
+# Normalization: Remove 'obs' from plugin name (since all are 'obs' plugins)
+
+rec {
+  gstreamer = callPackage ./gstreamer {};
+    obs-gstreamer = gstreamer; # Alias added 2022-07-21
+
   obs-move-transition = callPackage ./obs-move-transition.nix {};
   obs-multi-rtmp = libsForQt5.callPackage ./obs-multi-rtmp.nix {};
   obs-ndi = libsForQt5.callPackage ./obs-ndi.nix {};
diff --git a/pkgs/applications/video/obs-studio/plugins/gstreamer/default.nix b/pkgs/applications/video/obs-studio/plugins/gstreamer/default.nix
new file mode 100644
index 000000000000..20c49692b8d3
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/gstreamer/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gst_all_1
+, pkg-config
+, meson
+, ninja
+, obs-studio
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-gstreamer";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "fzwoch";
+    repo = "obs-gstreamer";
+    rev = "v${version}";
+    hash = "sha256-KhSBZcV2yILTf5+aNoYWDfNwPiJoyYPeIOQMDFvOusg=";
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+  buildInputs = with gst_all_1; [ gstreamer gst-plugins-base obs-studio ];
+
+  meta = with lib; {
+    description = "An OBS Studio source, encoder and video filter plugin to use GStreamer elements/pipelines in OBS Studio";
+    homepage = "https://github.com/fzwoch/obs-gstreamer";
+    maintainers = with maintainers; [ ahuzik ];
+    license = licenses.gpl2Plus;
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
deleted file mode 100644
index 20c49692b8d3..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gst_all_1
-, pkg-config
-, meson
-, ninja
-, obs-studio
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-gstreamer";
-  version = "0.3.3";
-
-  src = fetchFromGitHub {
-    owner = "fzwoch";
-    repo = "obs-gstreamer";
-    rev = "v${version}";
-    hash = "sha256-KhSBZcV2yILTf5+aNoYWDfNwPiJoyYPeIOQMDFvOusg=";
-  };
-
-  nativeBuildInputs = [ pkg-config meson ninja ];
-  buildInputs = with gst_all_1; [ gstreamer gst-plugins-base obs-studio ];
-
-  meta = with lib; {
-    description = "An OBS Studio source, encoder and video filter plugin to use GStreamer elements/pipelines in OBS Studio";
-    homepage = "https://github.com/fzwoch/obs-gstreamer";
-    maintainers = with maintainers; [ ahuzik ];
-    license = licenses.gpl2Plus;
-    platforms = [ "x86_64-linux" "i686-linux" ];
-  };
-}
