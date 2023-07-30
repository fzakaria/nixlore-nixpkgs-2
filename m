From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] argotlunar: review/fix a couple of things
Date: Sun, 30 Jul 2023 20:32:31 +0000
Message-ID: <246251.patch.d69adae782bc@nixpkgs.nixlore.dev>
In-Reply-To: <246251@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251/commits/d69adae782bc960b33d073c298a87f309dc1c480
X-GitHub-Login: betodealmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/argotlunar/default.nix | 64 +++++++++++++------
 1 file changed, 43 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
index ab6305487db0..5123df358c77 100644
--- a/pkgs/applications/audio/argotlunar/default.nix
+++ b/pkgs/applications/audio/argotlunar/default.nix
@@ -1,48 +1,70 @@
- { pkgs } :
+ { stdenv
+ , lib
+ , fetchFromGitHub
+ , alsa-lib
+ , freetype
+ , curl
+ , pkg-config
+ , cmake
+ , xorg
+ }:
 
-pkgs.stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "argotlunar";
   version = "2.1.0";
 
-  src = pkgs.fetchgit {
-    url = "https://github.com/mourednik/argotlunar";
+  src = fetchFromGitHub {
+    owner = "mourednik";
+    repo = "argotlunar";
     rev = "1527d5dd753a7af32600ac677337469bbf1d40cd";
-    sha256 = "sha256-U20ZUFrck/Y3GwqEnPZewnUN1YIFucgNsJJTMtWY3wE=";
+    hash = "sha256-U20ZUFrck/Y3GwqEnPZewnUN1YIFucgNsJJTMtWY3wE=";
   };
 
   buildInputs = [
-    pkgs.alsa-lib
-    pkgs.freetype
-    pkgs.curl
-    pkgs.pkg-config
-    pkgs.cmake
-    pkgs.xorg.libX11
-    pkgs.xorg.libXrandr
-    pkgs.xorg.libXinerama
-    pkgs.xorg.libxshmfence
-    pkgs.xorg.libXext
-    pkgs.xorg.libXcursor
+    alsa-lib
+    freetype
+    curl
+    pkg-config
+    cmake
+    xorg.libX11
+    xorg.libXrandr
+    xorg.libXinerama
+    xorg.libxshmfence
+    xorg.libXext
+    xorg.libXcursor
   ];
 
   configurePhase = ''
+    runHook preConfigure
+
     export HOME=$TMPDIR
     cmake . -B cmake-build
+
+    runHook postConfigure
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     cmake --build cmake-build --target all
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/lib/vst3
     mv /build/.vst3/Argotlunar.vst3 $out/lib/vst3/
+
+    runHook postInstall
   '';
 
-  meta = with pkgs.lib; {
+  meta = {
     homepage = "https://mourednik.github.io/argotlunar/";
     description = "A tool for creating surreal transformations of audio streams";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ betodealmeida ];
-    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ betodealmeida ];
+    platforms = lib.platforms.linux;
   };
-}
+})
