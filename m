From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengothic: 1.0.3756 -> 1.0.4259
Date: Sun, 13 Dec 2026 12:42:03 +0000
Message-ID: <601833.patch.e8a293adae11@nixpkgs.nixlore.dev>
In-Reply-To: <601833@nixpkgs.nixlore.dev>
References: <601833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601833/commits/e8a293adae11c4eb7a39a6205203535a2a6f6e1f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opengothic/package.nix | 31 +++++++++++++-------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/op/opengothic/package.nix b/pkgs/by-name/op/opengothic/package.nix
index 9a6c369b7f90..0acb5fbf734b 100644
--- a/pkgs/by-name/op/opengothic/package.nix
+++ b/pkgs/by-name/op/opengothic/package.nix
@@ -2,7 +2,6 @@
   alsa-lib,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
   glslang,
   imagemagick,
   lib,
@@ -12,6 +11,7 @@
   libxcursor,
   makeWrapper,
   ninja,
+  rapidjson,
   stdenv,
   vulkan-headers,
   vulkan-loader,
@@ -19,23 +19,22 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opengothic";
-  version = "1.0.3756";
+  version = "1.0.4259";
 
   src = fetchFromGitHub {
     owner = "Try";
     repo = "OpenGothic";
-    rev = "refs/tags/v0.92";
+    rev = "refs/tags/opengothic-v1.0.4259";
     fetchSubmodules = true;
-    hash = "sha256-6HCBmSjzV3nVDuD/7im6NtWLkDu+V+in2lUloEhp3Cc=";
+    hash = "sha256-TTjyJZ5VsE0NPGnI/xlh+FoEFiK6AfK7Wy7YQeWOb9w=";
   };
 
-  patches = [
-    # fix typo in cpu32 (popString returned a std::string built from a null pointer)
-    (fetchpatch {
-      url = "https://github.com/Try/OpenGothic/commit/c330012e8cd9568f177360f8da9bcd66ff89c5e9.patch";
-      hash = "sha256-mkGynAcBGNm5wEFVGrQ+2DjAX/z9CHkiaOUyosb551s=";
-    })
-  ];
+  # Bundled rapidjson 1.1.0 doesn't compile with newer Clang, use the one from nixpkgs
+  postPatch = ''
+    rm -r lib/rapidjson
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "include_directories(lib/rapidjson/include)" ""
+  '';
 
   nativeBuildInputs = [
     cmake
@@ -48,7 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     libicns
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    rapidjson
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     libglvnd
     libx11
@@ -77,10 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/bin/Gothic2Notr $contents/MacOS/
     makeWrapper $contents/MacOS/Gothic2Notr $out/bin/Gothic2Notr
 
-    # upstream ships a single 246x256 icon
+    # the last image in upstream's icon.ico is the 256x256 one
     for size in 16 32 128 256; do
-      magick ../icon.ico -background none -gravity center -extent 256x256 \
-        -resize ''${size}x''${size} icon_$size.png
+      magick '../icon.ico[-1]' -resize ''${size}x''${size} icon_$size.png
     done
     png2icns $contents/Resources/OpenGothic.icns icon_{16,32,128,256}.png
 
