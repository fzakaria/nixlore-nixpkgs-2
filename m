From: "Dylan Baker" <dylan@pnwbakers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] waffle: Use meson instead of cmake
Date: Tue, 22 Dec 2020 23:33:57 +0000
Message-ID: <107429.patch.fd4e4bd8bee3@nixpkgs.nixlore.dev>
In-Reply-To: <107429@nixpkgs.nixlore.dev>
References: <107429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107429/commits/fd4e4bd8bee303ac4756f806ec910f426fd5c447
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake build system is deprecated upstream.
---
 pkgs/development/libraries/waffle/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/waffle/default.nix b/pkgs/development/libraries/waffle/default.nix
index 66a1b7ab1450..aa59bf6fb9e8 100644
--- a/pkgs/development/libraries/waffle/default.nix
+++ b/pkgs/development/libraries/waffle/default.nix
@@ -1,7 +1,8 @@
 { stdenv
 , fetchFromGitLab
 , lib
-, cmake
+, meson
+, ninja
 , libGL
 , libglvnd
 , makeWrapper
@@ -9,6 +10,7 @@
 , wayland
 , libxcb
 , libX11
+, python3
 }:
 
 stdenv.mkDerivation rec {
@@ -32,12 +34,16 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    cmake
+    meson
+    ninja
     makeWrapper
     pkg-config
+    python3
   ];
 
-  cmakeFlags = [ "-Dplatforms=x11,wayland" ];
+  mesonFlags = [
+    "-Dgbm=disabled"
+  ];
 
   postInstall = ''
     wrapProgram $out/bin/wflinfo \
