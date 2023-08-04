From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] altserver: cleanup
Date: Fri, 04 Aug 2023 21:44:18 +0000
Message-ID: <247229.patch.27b7e86eeffc@nixpkgs.nixlore.dev>
In-Reply-To: <247229@nixpkgs.nixlore.dev>
References: <247229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247229/commits/27b7e86eeffc45a8addb87c0b59388ed78758e1c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unused arg
- Remove unneeded buildInput
- Remove redundant chmod +r
- Set meta.mainProgram
- Set meta.sourceProvenance as this is sourcing binary code
---
 pkgs/tools/misc/altserver-linux/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/altserver-linux/default.nix b/pkgs/tools/misc/altserver-linux/default.nix
index fb689d745e93..20251f7d17fe 100644
--- a/pkgs/tools/misc/altserver-linux/default.nix
+++ b/pkgs/tools/misc/altserver-linux/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , fetchurl
 , lib
-, autoPatchelfHook
 , avahi-compat
 }:
 
@@ -14,10 +13,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-C+fDrcaewRd6FQMrO443xdDk/vtHycQ5zWLCOLPqF/s=";
   };
 
-  buildInputs = [
-    avahi-compat
-  ];
-
   dontUnpack = true;
 
   installPhase = ''
@@ -25,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/bin
     cp $src $out/bin/alt-server
-    chmod u+rx $out/bin/alt-server
+    chmod u+x $out/bin/alt-server
 
     runHook postInstall
   '';
@@ -34,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NyaMisty/AltServer-Linux";
     description = "AltServer for AltStore, but on-device. Requires root privileges as well as running a custom anisette server currently.";
     license = licenses.agpl3;
+    mainProgram = "alt-server";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ max-amb ];
   };
