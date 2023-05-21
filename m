From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ueberzugpp: adjust options
Date: Sun, 21 May 2023 19:08:43 +0000
Message-ID: <233286.patch.7f9057a13336@nixpkgs.nixlore.dev>
In-Reply-To: <233286@nixpkgs.nixlore.dev>
References: <233286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233286/commits/7f9057a13336b98481df78973c40a51e76949d9e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/ueberzugpp/default.nix | 26 ++++++++++++++++------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/graphics/ueberzugpp/default.nix b/pkgs/tools/graphics/ueberzugpp/default.nix
index 4229283576e3..6fcdb53f85b4 100644
--- a/pkgs/tools/graphics/ueberzugpp/default.nix
+++ b/pkgs/tools/graphics/ueberzugpp/default.nix
@@ -18,9 +18,13 @@
 , chafa
 , libuuid
 , libossp_uuid
-, withOpencv ? stdenv.isLinux
+, enableOpencv ? stdenv.isLinux
 , opencv
-, withX11 ? stdenv.isLinux
+, enableSway ? stdenv.isLinux
+, extra-cmake-modules
+, wayland
+, wayland-protocols
+, enableX11 ? stdenv.isLinux
 , xorg
 , withoutStdRanges ? stdenv.isDarwin
 , range-v3
@@ -47,10 +51,11 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    cli11
   ];
 
   buildInputs = [
@@ -66,19 +71,26 @@ stdenv.mkDerivation rec {
     libsixel
     microsoft-gsl
     chafa
+    cli11
     (if stdenv.isLinux then libuuid else libossp_uuid)
-  ] ++ lib.optionals withOpencv [
+  ] ++ lib.optionals enableOpencv [
     opencv
-  ] ++ lib.optionals withX11 [
+  ] ++ lib.optionals enableSway [
+    extra-cmake-modules
+    wayland
+    wayland-protocols
+  ] ++ lib.optionals enableX11 [
     xorg.libX11
     xorg.xcbutilimage
   ] ++ lib.optionals withoutStdRanges [
     range-v3
   ];
 
-  cmakeFlags = lib.optionals (!withOpencv) [
+  cmakeFlags = lib.optionals (!enableOpencv) [
     "-DENABLE_OPENCV=OFF"
-  ] ++ lib.optionals (!withX11) [
+  ] ++ lib.optionals enableSway [
+    "-DENABLE_SWAY=ON"
+  ] ++ lib.optionals (!enableX11) [
     "-DENABLE_X11=OFF"
   ];
 
