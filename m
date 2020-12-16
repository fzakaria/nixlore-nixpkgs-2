From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] monado: Add serviceSupport option
Date: Wed, 16 Dec 2020 05:33:57 +0000
Message-ID: <107001.patch.6c60c874af68@nixpkgs.nixlore.dev>
In-Reply-To: <107001@nixpkgs.nixlore.dev>
References: <107001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107001/commits/6c60c874af68defddb514d17e23a357a8289c6c4
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This controls XRT_FEATURE_SERVICE. See
https://gitlab.freedesktop.org/monado/monado/-/blob/master/doc/targets.md#xrt_feature_service-disabled
for more info.
---
 pkgs/development/libraries/monado/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/monado/default.nix b/pkgs/development/libraries/monado/default.nix
index 4faf16969567..b18ba5fc74e1 100644
--- a/pkgs/development/libraries/monado/default.nix
+++ b/pkgs/development/libraries/monado/default.nix
@@ -1,7 +1,12 @@
 { stdenv, fetchFromGitLab, writeText, cmake, doxygen, glslang, pkgconfig
 , python3, SDL2, dbus, eigen, gst-plugins-base, gstreamer, hidapi, libXrandr
 , libav, libjpeg, libsurvive, libusb1, libuv, opencv, openhmd, vulkan-headers
-, vulkan-loader, wayland, wayland-protocols }:
+, vulkan-loader, wayland, wayland-protocols
+# Set as 'false' to build monado without service support, i.e. allow VR
+# applications linking against libopenxr_monado.so to use OpenXR standalone
+# instead of via the monado-service program. For more information see:
+# https://gitlab.freedesktop.org/monado/monado/-/blob/master/doc/targets.md#xrt_feature_service-disabled
+, serviceSupport ? true }:
 
 stdenv.mkDerivation rec {
   pname = "monado";
@@ -17,7 +22,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake doxygen glslang pkgconfig python3 ];
 
-  cmakeFlags = [ "-DXRT_BUILD_DRIVER_SURVIVE=On" ];
+  cmakeFlags = [
+    "-DXRT_BUILD_DRIVER_SURVIVE=On"
+    "-DXRT_FEATURE_SERVICE=${if serviceSupport then "ON" else "OFF"}"
+  ];
 
   buildInputs = [
     SDL2
