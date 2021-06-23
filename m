From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] fixed tonelib-gfx
Date: Wed, 23 Jun 2021 13:32:18 +0000
Message-ID: <127904.patch.a09327ecdaa3@nixpkgs.nixlore.dev>
In-Reply-To: <127904@nixpkgs.nixlore.dev>
References: <127904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127904/commits/a09327ecdaa30f13dce9696b3038799a3f5d38f4
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/tonelib-gfx/default.nix             | 72 ++++++++++---------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
index a85aa02e795b..c57f0c7cc585 100644
--- a/pkgs/applications/audio/tonelib-gfx/default.nix
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -13,44 +13,48 @@
 , freetype
 }:
 
-stdenv.mkDerivation
-{
-  name = "tonelib-gfx";
-  src = fetchurl
-    {
-      url = "https://www.tonelib.net/download/ToneLib-GFX-amd64.deb";
-      sha256 = "sha256-wdX3SQSr0IZHsTUl+1Y0iETme3gTyryexhZ/9XHkGeo=";
-    };
-  unpackPhase = "true";
-  buildInputs =
-    [
-      dpkg
-      gtk3
-      glib
-      desktop-file-utils
-      alsaLib
-      libjack2
-      harfbuzz
-      fribidi
-      pango
-      freetype
-    ];
-  nativeBuildInputs =
-    [
-      autoPatchelfHook
-    ];
-  installPhase =
-    ''
-      mkdir -p $out/
-      dpkg -x $src $out 
-      cp $out/usr/* $out/ -r
-      mv $out/bin/ToneLib-GFX $out/bin/tonelib-gfx
-      rm $out/usr/ -r
-    '';
+stdenv.mkDerivation rec {
+  pname = "tonelib-gfx";
+  version = "4.6.6";
+
+  src = fetchurl {
+    url = "https://www.tonelib.net/download/0509/ToneLib-GFX-amd64.deb";
+    sha256 = "sha256-wdX3SQSr0IZHsTUl+1Y0iETme3gTyryexhZ/9XHkGeo=";
+  };
+
+  dontUnpack = "true";
+
+
+  buildInputs = [
+    dpkg
+    gtk3
+    glib
+    desktop-file-utils
+    alsaLib
+    libjack2
+    harfbuzz
+    fribidi
+    pango
+    freetype
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    mkdir -p $out/
+    dpkg -x $src $out 
+    cp $out/usr/* $out/ -r
+    mv $out/bin/ToneLib-GFX $out/bin/tonelib-gfx
+    rm $out/usr/ -r
+  '';
+
   meta = with lib; {
     description = "Tonelib GFX is an amp and effects modeling software for electric guitar and bass.";
     homepage = "https://tonelib.net/";
     license = licenses.unfree;
+    maintainers = with maintainers; [ dan4ik605743 ];
     platforms = platforms.linux;
   };
 }
