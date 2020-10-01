From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabnine: fix build
Date: Thu, 01 Oct 2020 17:46:34 +0000
Message-ID: <99310.patch.7a6faaec5926@nixpkgs.nixlore.dev>
In-Reply-To: <99310@nixpkgs.nixlore.dev>
References: <99310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99310/commits/7a6faaec5926430463b56a6936ec708ef5dbfdc2
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored by: @onsails
---
 pkgs/development/tools/tabnine/default.nix | 24 ++++++++++++----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
index 7ced6dbb00c5..6e49bd2aafc5 100644
--- a/pkgs/development/tools/tabnine/default.nix
+++ b/pkgs/development/tools/tabnine/default.nix
@@ -1,34 +1,36 @@
 { stdenv, lib, fetchurl }:
 
 let
-  target =
+  version = "3.1.1";
+  src =
     if stdenv.hostPlatform.system == "x86_64-darwin" then
-      "x86_64-apple-darwin"
+      fetchurl {
+        url = "https://update.tabnine.com/${version}/x86_64-apple-darwin/TabNine";
+        sha256 = "w+Ufy4pICfQmseKCeohEQIP0VD6YrkYTEn41HX40Zlw=";
+      }
     else if stdenv.hostPlatform.system == "x86_64-linux" then
-      "x86_64-unknown-linux-musl"
+      fetchurl {
+        url = "https://update.tabnine.com/${version}/x86_64-unknown-linux-musl/TabNine";
+        sha256 = "hSltZWQz2BRFut0NDI4fS/N8XxFJaYGHRtV3llBVOY4=";
+      }
     else throw "Not supported on ${stdenv.hostPlatform.system}";
 in stdenv.mkDerivation rec {
   pname = "tabnine";
-  version = "3.1.1";
 
-  src = fetchurl {
-    url = "https://update.tabnine.com/${version}/${target}/TabNine";
-    sha256 = "w+Ufy4pICfQmseKCeohEQIP0VD6YrkYTEn41HX40Zlw=";
-  };
+  inherit version src;
 
   dontBuild = true;
   dontUnpack = true;
 
   installPhase = ''
-    chmod +x $src
     mkdir -p $out/bin
     ln -s $src $out/bin/TabNine
   '';
 
-  meta = {
+  meta = with lib; {
     homepage = "https://tabnine.com";
     description = "Smart Compose for code that uses deep learning to help you write code faster";
-    license = lib.licenses.unfree;
+    license = licenses.unfree;
     platforms = [ "x86_64-darwin" "x86_64-linux" ];
   };
 }
