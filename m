From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glmark2: switch to meson
Date: Mon, 27 Feb 2023 10:40:17 +0000
Message-ID: <218591.patch.4c9a2763f26b@nixpkgs.nixlore.dev>
In-Reply-To: <218591@nixpkgs.nixlore.dev>
References: <218591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218591/commits/4c9a2763f26b8b88d1f3e584218103cb9a994eda
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled waf is so old it doesn't support cross-compilation.
---
 pkgs/tools/graphics/glmark2/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/graphics/glmark2/default.nix b/pkgs/tools/graphics/glmark2/default.nix
index 5503e9eb38e0..20447a77eed3 100644
--- a/pkgs/tools/graphics/glmark2/default.nix
+++ b/pkgs/tools/graphics/glmark2/default.nix
@@ -3,6 +3,8 @@
 , fetchFromGitHub
 , pkg-config
 , makeWrapper
+, meson
+, ninja
 , libjpeg
 , libpng
 , xorg
@@ -10,11 +12,9 @@
 , libGL
 , libdrm
 , udev
-, python3
 , wayland
 , wayland-protocols
 , mesa
-, wafHook
 }:
 
 stdenv.mkDerivation rec {
@@ -28,21 +28,20 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-WCvc5GqrAdpIKQ4LVqwO6ZGbzBgLCl49NxiGJynIjSQ=";
   };
 
-  nativeBuildInputs = [ pkg-config wafHook makeWrapper ];
+  nativeBuildInputs = [ pkg-config makeWrapper meson ninja ];
   buildInputs = [
     libjpeg
     libpng
     xorg.libxcb
     libX11
     libdrm
-    python3
     udev
     wayland
     wayland-protocols
     mesa
   ];
 
-  wafConfigureFlags = [ "--with-flavors=x11-gl,x11-glesv2,drm-gl,drm-glesv2,wayland-gl,wayland-glesv2" ];
+  mesonFlags = [ "-Dflavors=x11-gl,x11-glesv2,drm-gl,drm-glesv2,wayland-gl,wayland-glesv2" ];
 
   postInstall = ''
     for binary in $out/bin/glmark2*; do
