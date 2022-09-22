From: "wyndon" <git_pzpbjt5v@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] looking-glass-client: B5.0.1 -> B6-rc1
Date: Thu, 22 Sep 2022 12:15:20 +0000
Message-ID: <192430.patch.3f10fb24e88e@nixpkgs.nixlore.dev>
In-Reply-To: <192430@nixpkgs.nixlore.dev>
References: <192430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192430/commits/3f10fb24e88e4d66c84a936f8d105fd4073889c9
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/looking-glass-client/default.nix    | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index 60db5708922f..6d1a75fa0573 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -1,7 +1,8 @@
 { stdenv, lib, fetchFromGitHub, makeDesktopItem, cmake, pkg-config
 , freefont_ttf, spice-protocol, nettle, libbfd, fontconfig, libffi, expat
 , libxkbcommon, libGL, libXext, libXrandr, libXi, libXScrnSaver, libXinerama
-, libXcursor, libXpresent, wayland, wayland-protocols
+, libXcursor, libXpresent, wayland, wayland-protocols, pipewire, libpulseaudio
+, libsamplerate
 }:
 
 let
@@ -16,13 +17,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "looking-glass-client";
-  version = "B5.0.1";
+  version = "B6-rc1";
 
   src = fetchFromGitHub {
     owner = "gnif";
     repo = "LookingGlass";
     rev = version;
-    sha256 = "sha256-UzZQU5SzJ2mo9QBweQB0VJSnKfzgTG5QaKpIQN/6LCE=";
+    sha256 = "sha256-FZjwLY2XtPGhwc/GyAAH2jvFOp61lSqXqXjz0UBr7uw=";
     fetchSubmodules = true;
   };
 
@@ -47,6 +48,9 @@ stdenv.mkDerivation rec {
     libXrandr
     wayland
     wayland-protocols
+    pipewire
+    libpulseaudio
+    libsamplerate
   ];
 
   cmakeFlags = [ "-DOPTIMIZE_FOR_NATIVE=OFF" ];
