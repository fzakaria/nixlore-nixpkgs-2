From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiji: 20201104-1356 -> 20221201-1017
Date: Sat, 03 Dec 2022 04:11:57 +0000
Message-ID: <204232.patch.69ad97481e23@nixpkgs.nixlore.dev>
In-Reply-To: <204232@nixpkgs.nixlore.dev>
References: <204232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204232/commits/69ad97481e233f0f2a14e2dcb593565b6fdb5946
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fiji/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
index 039eb45a2967..3c4f2d6f1c13 100644
--- a/pkgs/applications/graphics/fiji/default.nix
+++ b/pkgs/applications/graphics/fiji/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchzip
 , makeWrapper
 , autoPatchelfHook
 , jdk11
@@ -10,11 +10,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "fiji";
-  version = "20201104-1356";
+  version = "20221201-1017";
 
-  src = fetchurl {
-    url = "https://downloads.imagej.net/${pname}/archive/${version}/${pname}-nojre.tar.gz";
-    sha256 = "1jv4wjjkpid5spr2nk5xlvq3hg687qx1n5zh8zlw48y1y09c4q7a";
+  src = fetchzip {
+    url = "https://downloads.imagej.net/${pname}/archive/${version}/${pname}-nojre.zip";
+    sha256 = "sha256-opok3OFYiiM7k3VhruGfGBlQYlJ1KsFPFqnCSLRmIn4=";
   };
 
   dontBuild = true;
@@ -55,7 +55,8 @@ stdenv.mkDerivation rec {
 
     makeWrapper $out/bin/.fiji-launcher-hack $out/bin/fiji \
       --prefix PATH : ${lib.makeBinPath [ jdk11 ]} \
-      --set JAVA_HOME ${jdk11.home}
+      --set JAVA_HOME ${jdk11.home} \
+      --add-flags "--system --default-gc"
 
     ln $out/fiji/images/icon.png $out/share/pixmaps/fiji.png
 
