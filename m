From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gst_all_1.gst-plugins-bad: add webrtc-audio-processing_0_3
Date: Sat, 05 Feb 2022 21:30:50 +0000
Message-ID: <158280.patch.c1af98f3630c@nixpkgs.nixlore.dev>
In-Reply-To: <158280@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280/commits/c1af98f3630c244c22b4dcb71730e3dff32f0de9
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index be75ea2892db..8cea6205cf57 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -20,6 +20,7 @@
 , lrdf
 , ladspaH
 , libnice
+, webrtc-audio-processing
 , webrtc-audio-processing_1
 , lilv
 , lv2
@@ -127,7 +128,8 @@ stdenv.mkDerivation rec {
     ldacbt
     libass
     libkate
-    webrtc-audio-processing_1 # webrtc
+    webrtc-audio-processing # required by webrtcdsp
+    webrtc-audio-processing_1 # required by isac
     libbs2b
     libmodplug
     libmicrodns
@@ -257,7 +259,6 @@ stdenv.mkDerivation rec {
     "-Dwpe=disabled" # required `wpe-webkit` library not packaged in nixpkgs as of writing
     "-Dzxing=disabled" # required `zxing-cpp` library not packaged in nixpkgs as of writing
     "-Dgs=disabled" # depends on `google-cloud-cpp`
-    "-Disac=disabled" # depends on `webrtc-audio-coding-1` not packaged in nixpkgs as of writing
     "-Donnx=disabled" # depends on `libonnxruntime` not packaged in nixpkgs as of writing
     "-Dopenaptx=disabled" # depends on older version of `libopenaptx` due to licensing conflict https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/merge_requests/2235
   ]
