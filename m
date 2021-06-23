From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] fixed tonelib-gfx
Date: Wed, 23 Jun 2021 14:46:49 +0000
Message-ID: <127919.patch.b93d102ab197@nixpkgs.nixlore.dev>
In-Reply-To: <127919@nixpkgs.nixlore.dev>
References: <127919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127919/commits/b93d102ab19752f6ed7265fb9d516d3cd2b0e98c
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tonelib-gfx/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
index 124e93bf0b8a..cb29e494d241 100644
--- a/pkgs/applications/audio/tonelib-gfx/default.nix
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-wdX3SQSr0IZHsTUl+1Y0iETme3gTyryexhZ/9XHkGeo=";
   };
 
-  dontUnpack = "true";
-
   buildInputs = [
     dpkg
     gtk3
@@ -42,12 +40,14 @@ stdenv.mkDerivation rec {
     autoPatchelfHook
   ];
 
+  unpackPhase = ''
+    mkdir -p $TMP/ $out/
+    dpkg -x $src $TMP
+  '';
+
   installPhase = ''
-    mkdir -p $out/
-    dpkg -x $src $out 
-    cp $out/usr/* $out/ -r
+    cp -R $TMP/usr/* $out/
     mv $out/bin/ToneLib-GFX $out/bin/tonelib-gfx
-    rm $out/usr/ -r
   '';
 
   meta = with lib; {
