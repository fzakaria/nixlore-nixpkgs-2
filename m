From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/61] talon: use binary wav2letter and skiasharp
Date: Mon, 30 Jan 2023 10:02:34 +0000
Message-ID: <213532.patch.70c8c19a6ace@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/70c8c19a6acec6fc063605cc1bd7e15e439f84fb
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../accessibility/talon/default.nix           | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/accessibility/talon/default.nix b/pkgs/applications/accessibility/talon/default.nix
index 80887e990150..771822d229c3 100644
--- a/pkgs/applications/accessibility/talon/default.nix
+++ b/pkgs/applications/accessibility/talon/default.nix
@@ -41,6 +41,8 @@
 , openssl
 , libusb
 , callPackage
+, useBinaryWav2letter ? true # large dependency
+, useBinarySkiaSharp ? true # large dependency
 }:
 
 let
@@ -48,7 +50,7 @@ let
   python3 = python39;
   w2ldecode = callPackage ./w2ldecode.nix { };
   # TODO try latest version of wav2letter in https://github.com/flashlight/flashlight/tree/main/flashlight/app/asr
-  # flashlight is not in nixpkgs
+  # TODO fix build: flashlight, wav2letter, ...
   wav2letter = callPackage ./wav2letter_0_2.nix { };
 in
 
@@ -171,9 +173,14 @@ stdenv.mkDerivation rec {
     qt5.qtsvg
     qt5.qtgamepad
     python3
-    wav2letter
     w2ldecode
-  ];
+  ] /*++ (lib.optionals !useBinaryWav2letter [
+    # TODO fix build
+    wav2letter
+  ])*/ /*++ (lib.optionals !useBinarySkiaSharp [
+    # TODO add to nixpkgs
+    SkiaSharp
+  ])*/;
 
   dontBuild = true;
   dontConfigure = true;
@@ -189,10 +196,10 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/applications
     mkdir -p $out/opt/talon
 
+    # copy binaries
     cp talon $out/bin
-
-    # TODO build from https://github.com/mono/SkiaSharp
-    cp lib/libSkiaSharp.so $out/lib
+    ${if useBinarySkiaSharp then "cp lib/libSkiaSharp.so $out/lib" else ""}
+    ${if useBinaryWav2letter then "cp lib/libw2l-o.so $out/lib" else ""}
 
     # TODO copy some? dont copy all python
     rm -rf resources/python
