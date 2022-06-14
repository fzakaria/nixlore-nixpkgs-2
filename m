From: "Armin Rothfuss" <armin@rothfuss-web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: Add option to build with Qt(5)
Date: Tue, 14 Jun 2022 14:42:30 +0000
Message-ID: <177649.patch.3c6def967b7a@nixpkgs.nixlore.dev>
In-Reply-To: <177649@nixpkgs.nixlore.dev>
References: <177649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177649/commits/3c6def967b7a566f8e7e80c00a92ac13e919c051
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/3.x.nix | 3 +++
 pkgs/development/libraries/opencv/4.x.nix | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index 00c595d1d2da..e4cef8d573ea 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -22,6 +22,7 @@
 , enablePython    ? false, pythonPackages ? null
 , enableGtk2      ? false, gtk2
 , enableGtk3      ? false, gtk3
+, enableQt        ? false, libsForQt5
 , enableVtk       ? false, vtk
 , enableFfmpeg    ? false, ffmpeg
 , enableGStreamer ? false, gst_all_1
@@ -193,6 +194,7 @@ stdenv.mkDerivation {
     ++ lib.optional enablePython pythonPackages.python
     ++ lib.optional enableGtk2 gtk2
     ++ lib.optional enableGtk3 gtk3
+    ++ lib.optional enableQt libsForQt5.full
     ++ lib.optional enableVtk vtk
     ++ lib.optional enableJPEG libjpeg
     ++ lib.optional enablePNG libpng
@@ -243,6 +245,7 @@ stdenv.mkDerivation {
     (opencvFlag "CUDA" enableCuda)
     (opencvFlag "CUBLAS" enableCuda)
     (opencvFlag "TBB" enableTbb)
+    (opencvFlag "QT" enableQt)
   ] ++ lib.optionals enableCuda [
     "-DCUDA_FAST_MATH=ON"
     "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index c84740ebcdc9..f55cec2a2831 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -45,6 +45,8 @@
 , gtk3
 , enableVtk ? false
 , vtk
+, enableQt ? false
+, libsForQt5
 , enableFfmpeg ? true
 , ffmpeg
 , enableGStreamer ? true
@@ -250,6 +252,7 @@ stdenv.mkDerivation {
     ++ lib.optional enableGtk2 gtk2
     ++ lib.optional enableGtk3 gtk3
     ++ lib.optional enableVtk vtk
+    ++ lib.optional enableQt libsForQt5.full
     ++ lib.optional enableJPEG libjpeg
     ++ lib.optional enablePNG libpng
     ++ lib.optional enableTIFF libtiff
@@ -305,6 +308,7 @@ stdenv.mkDerivation {
     (opencvFlag "CUDA" enableCuda)
     (opencvFlag "CUBLAS" enableCuda)
     (opencvFlag "TBB" enableTbb)
+    (opencvFlag "QT" enableQt)
   ] ++ lib.optionals enableCuda [
     "-DCUDA_FAST_MATH=ON"
     "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
