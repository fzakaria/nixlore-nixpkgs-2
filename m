From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pw-viz: fix wayland
Date: Tue, 02 May 2023 19:42:39 +0000
Message-ID: <229530.patch.88c3f567c2f8@nixpkgs.nixlore.dev>
In-Reply-To: <229530@nixpkgs.nixlore.dev>
References: <229530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229530/commits/88c3f567c2f8a2629ed27b0275723bcffd25dc78
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pw-viz/default.nix | 31 ++++++++++++-----------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/pw-viz/default.nix b/pkgs/applications/misc/pw-viz/default.nix
index c4afc80830db..3d905b835c41 100644
--- a/pkgs/applications/misc/pw-viz/default.nix
+++ b/pkgs/applications/misc/pw-viz/default.nix
@@ -1,15 +1,15 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, cmake
 , pkg-config
-, expat
-, fontconfig
-, freetype
 , libGL
-, libxkbcommon
 , pipewire
-, wayland
+, freetype
+, fontconfig
 , xorg
+, libxkbcommon
+, wayland
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
     owner = "ax9d";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-lw4whdh8tNoS5XUlamQCq8f8z8K59uD90PSSo3skeyo=";
+    hash = "sha256-lw4whdh8tNoS5XUlamQCq8f8z8K59uD90PSSo3skeyo=";
   };
 
   cargoLock = {
@@ -30,26 +30,27 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config cmake ];
 
   buildInputs = [
-    expat
-    fontconfig
-    freetype
     libGL
-    libxkbcommon
+    freetype
+    fontconfig
     pipewire
     rustPlatform.bindgenHook
-    wayland
     xorg.libX11
     xorg.libXcursor
     xorg.libXi
-    xorg.libXrandr
+    xorg.libxcb
+    libxkbcommon
+    wayland
   ];
 
   postFixup = ''
-    patchelf $out/bin/pw-viz \
-      --add-rpath ${lib.makeLibraryPath [ libGL libxkbcommon wayland ]}
+    patchelf $out/bin/pw-viz --add-rpath ${lib.makeLibraryPath [
+      libGL xorg.libXrandr wayland
+      libxkbcommon
+    ]}
   '';
 
   # enables pipewire API deprecated in 0.3.64
