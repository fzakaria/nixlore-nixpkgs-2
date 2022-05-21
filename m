From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jflap: refactoring
Date: Sat, 21 May 2022 16:34:03 +0000
Message-ID: <173905.patch.ee7127d03b55@nixpkgs.nixlore.dev>
In-Reply-To: <173905@nixpkgs.nixlore.dev>
References: <173905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173905/commits/ee7127d03b55467a4812340efc6fcc1416a6156d
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 .../science/programming/jflap/default.nix     | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/programming/jflap/default.nix b/pkgs/applications/science/programming/jflap/default.nix
index 4a6193f1acb7..908d526eece0 100644
--- a/pkgs/applications/science/programming/jflap/default.nix
+++ b/pkgs/applications/science/programming/jflap/default.nix
@@ -1,24 +1,36 @@
-{ lib, stdenv, fetchurl, jre, makeWrapper }:
+{ lib
+, stdenvNoCC
+, fetchurl
+, jre8
+, makeWrapper
+}:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "jflap";
   version = "7.1";
 
   src = fetchurl {
-    url = "https://www.jflap.org/jflaptmp/july27-18/JFLAP7.1.jar";
+    url = "https://www.jflap.org/jflaptmp/july27-18/JFLAP${version}.jar";
     sha256 = "oiwJXdxWsYFj6Ovu7xZbOgTLVw8160a5YQUWbgbJlAY=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    jre8
+  ];
 
   dontUnpack = true;
-  dontBuild = true;
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/java
     cp -s $src $out/share/java/jflap.jar
-    makeWrapper ${jre}/bin/java $out/bin/jflap --add-flags "-jar $out/share/java/jflap.jar"
+    makeWrapper ${jre8}/bin/java $out/bin/jflap \
+      --prefix _JAVA_OPTIONS : "-Dawt.useSystemAAFontSettings=on" \
+      --add-flags "-jar $out/share/java/jflap.jar"
     runHook postInstall
   '';
 
@@ -28,6 +40,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     maintainers = [ maintainers.grnnja ];
-    platforms = platforms.all;
+    platforms = jre8.meta.platforms;
   };
 }
