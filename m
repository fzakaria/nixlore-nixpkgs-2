From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duckstation: 2021-10-01 -> 2021-10-19
Date: Sun, 24 Oct 2021 12:29:08 +0000
Message-ID: <142741.patch.cc3933a5cadb@nixpkgs.nixlore.dev>
In-Reply-To: <142741@nixpkgs.nixlore.dev>
References: <142741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142741/commits/cc3933a5cadb03b19eb47dbb819467de3d99b531
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/duckstation/default.nix | 24 ++++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
index e4cf7d89b3b8..377ea3e62163 100644
--- a/pkgs/misc/emulators/duckstation/default.nix
+++ b/pkgs/misc/emulators/duckstation/default.nix
@@ -12,19 +12,21 @@
 , gtk3
 , libevdev
 , curl
-, libpulseaudio
+, libpulseaudio ? null
 , sndio
 , mesa
+, vulkan-loader ? null
+, wayland
 }:
 mkDerivation rec {
   pname = "duckstation";
-  version = "unstable-2021-10-01";
+  version = "unstable-2021-10-19";
 
   src = fetchFromGitHub {
     owner = "stenzek";
     repo = pname;
-    rev = "a7096f033ecca48827fa55825fc0d0221265f1c2";
-    sha256 = "sha256-e/Y1TJBuY76q3/0MCAqu9AJzLxIoJ8FJUV5vc/AgcjA=";
+    rev = "96f4fdf8d88ff3a120f3bc409a6a6487cdcbd55f";
+    sha256 = "sha256-WWsi7kmFEYES2BoNKIFF1+lKHJGP3hbTZ9o3eWp+EcE=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config extra-cmake-modules wrapQtAppsHook qttools ];
@@ -38,11 +40,13 @@ mkDerivation rec {
     mesa
     curl
     libpulseaudio
+    wayland
+    vulkan-loader
   ];
 
   cmakeFlags = [
-    "-DUSE_DRMKMS=ON"
-    "-DUSE_EGL=ON"
+    #"-DUSE_DRMKMS=ON" # Broken in combination with Wayland, https://github.com/stenzek/duckstation/issues/2630
+    "-DUSE_WAYLAND=ON"
   ];
 
   postPatch = ''
@@ -76,9 +80,13 @@ mkDerivation rec {
     runHook postCheck
   '';
 
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
+  ];
+
   # TODO:
-  # - vulkan graphics backend (OpenGL works).
-  # - default sound backend (cubeb) does not work, but SDL does.
+  # - default sound backend (cubeb) does not work, but SDL does. Strangely, switching to cubeb while a game is running makes it work.
+
   meta = with lib; {
     description = "PlayStation 1 emulator focusing on playability, speed and long-term maintainability";
     homepage = "https://github.com/stenzek/duckstation";
