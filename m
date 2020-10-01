From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabnine: fix build
Date: Thu, 01 Oct 2020 17:58:48 +0000
Message-ID: <99312.patch.7d91de67ee79@nixpkgs.nixlore.dev>
In-Reply-To: <99312@nixpkgs.nixlore.dev>
References: <99312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99312/commits/7d91de67ee797fca65d2307c2f2d494bb52f43bc
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tabnine/default.nix | 24 +++++++++++++---------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
index 7ced6dbb00c5..d9e87dbf4780 100644
--- a/pkgs/development/tools/tabnine/default.nix
+++ b/pkgs/development/tools/tabnine/default.nix
@@ -1,28 +1,32 @@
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
+  inherit version;
+  inherit src;
 
   dontBuild = true;
   dontUnpack = true;
 
   installPhase = ''
-    chmod +x $src
     mkdir -p $out/bin
-    ln -s $src $out/bin/TabNine
+    cp $src $out/bin/TabNine
+    chmod +x $out/bin/TabNine
   '';
 
   meta = {
