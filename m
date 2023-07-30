From: "Beto Dealmeida" <roberto@dealmeida.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Small fixes
Date: Sun, 30 Jul 2023 20:32:32 +0000
Message-ID: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
In-Reply-To: <246251@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251/commits/357bb3159cf42ee384ca8ef0ca0ab2b055c341cc
X-GitHub-Login: betodealmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/argotlunar/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
index 5123df358c77..1cb8420a7f1b 100644
--- a/pkgs/applications/audio/argotlunar/default.nix
+++ b/pkgs/applications/audio/argotlunar/default.nix
@@ -20,12 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-U20ZUFrck/Y3GwqEnPZewnUN1YIFucgNsJJTMtWY3wE=";
   };
 
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
   buildInputs = [
     alsa-lib
     freetype
     curl
-    pkg-config
-    cmake
     xorg.libX11
     xorg.libXrandr
     xorg.libXinerama
@@ -55,7 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/lib/vst3
-    mv /build/.vst3/Argotlunar.vst3 $out/lib/vst3/
+    cd cmake-build/Argotlunar_artefacts
+    cp -r VST3/Argotlunar.vst3 $out/lib/vst3/
 
     runHook postInstall
   '';
