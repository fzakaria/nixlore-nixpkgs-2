From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ganttproject-bin: 2.8.10 -> 3.1.31
Date: Wed, 09 Feb 2022 07:58:31 +0000
Message-ID: <158757.patch.ce35b648ae60@nixpkgs.nixlore.dev>
In-Reply-To: <158757@nixpkgs.nixlore.dev>
References: <158757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158757/commits/ce35b648ae6098453c72034488d71a9ed872ac25
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/ganttproject-bin/default.nix         | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/ganttproject-bin/default.nix b/pkgs/applications/misc/ganttproject-bin/default.nix
index 76a19f5188c8..aeefc457e96b 100644
--- a/pkgs/applications/misc/ganttproject-bin/default.nix
+++ b/pkgs/applications/misc/ganttproject-bin/default.nix
@@ -1,19 +1,22 @@
-{ lib, stdenv, fetchzip, makeDesktopItem, makeWrapper
-, jre
+{ lib
+, stdenv
+, fetchzip
+, makeDesktopItem
+, makeWrapper
+, openjdk11
 }:
 
 stdenv.mkDerivation rec {
   pname = "ganttproject-bin";
-  version = "2.8.10";
+  version = "3.1.3100";
 
-  src = let build = "r2364"; in fetchzip {
-    sha256 = "0cclgyqv4f9pjsdlh93cqvgbzrp8ajvrpc2xszs03sknqz2kdh7r";
-    url = "https://dl.ganttproject.biz/ganttproject-${version}/"
-        + "ganttproject-${version}-${build}.zip";
+  src = fetchzip {
+    sha256 = "sha256-hw2paak0P670/kemiuqYHIaN0uUtkVKy+AX2X7OdnJ4=";
+    url = "https://dl.ganttproject.biz/ganttproject-${version}/ganttproject-${version}.zip";
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jre ];
+  buildInputs = [ openjdk11 ];
 
   installPhase = let
 
@@ -27,9 +30,7 @@ stdenv.mkDerivation rec {
       categories = "Office;";
     };
 
-    javaOptions = [
-      "-Dawt.useSystemAAFontSettings=on"
-    ];
+    javaOptions = [ "-Dawt.useSystemAAFontSettings=on" ];
 
   in ''
     mkdir -pv "$out/share/ganttproject"
@@ -37,7 +38,7 @@ stdenv.mkDerivation rec {
 
     mkdir -pv "$out/bin"
     wrapProgram "$out/share/ganttproject/ganttproject" \
-      --set JAVA_HOME "${jre}" \
+      --set JAVA_HOME "${openjdk11}" \
       --set _JAVA_OPTIONS "${builtins.toString javaOptions}"
 
     mv -v "$out/share/ganttproject/ganttproject" "$out/bin"
