From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fixed grakn wrapper script for linux
Date: Sun, 14 Mar 2021 17:54:51 +0000
Message-ID: <116334.patch.eaf6158e8557@nixpkgs.nixlore.dev>
In-Reply-To: <116334@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334/commits/eaf6158e85570773a2dd497a31b09d47e564b75b
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/grakn/grakn.nix | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
index 11fbf420f33e..3c55bd89e83d 100644
--- a/pkgs/servers/grakn/grakn.nix
+++ b/pkgs/servers/grakn/grakn.nix
@@ -1,19 +1,42 @@
-{ lib, stdenv, openjdk, fetchurl }:
-
+{ stdenv, openjdk, fetchurl, graknHome?"~/.grakn_home"}:
+let graknDir = "grakn-core-all-linux-2.0.0-alpha-9";
+in
 stdenv.mkDerivation rec {
     pname = "grakn";
     version = "1.8.4";
 
-    src = fetchurl {
+    src = builtins.fetchTarball {
         url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-linux-2.0.0-alpha-9.tar.gz";
-        sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
+        sha256 = "04g5n6nhffs1gc8gzmrblz6sv74sgi9c9vk6b3dsh2133zm8h8mk";
     };
 
     buildDepends = [ openjdk ];
+    buildPhase = ''
+        graknFile=./${graknDir}/grakn
+        sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" $graknFile
+        sed -i "85s#java#${openjdk}/bin/java#" $graknFile
+        sed -i "54s#java#${openjdk}/bin/java#" $graknFile
+        sed -i "79s#java#${openjdk}/bin/java#" $graknFile
+        '';
+    installPhase = ''
+        mkdir $out
+        cp -r ./${graknDir} $out
+        echo "
+if [ ! -f ${graknHome}/grakn ]; then 
+    mkdir -p ${graknHome}; 
+    cp -r $out/${graknDir}/* ${graknHome}; 
+    chmod -R u+rw ${graknHome}
+    chmod u+x ${graknHome}/grakn
+fi; 
+${graknHome}/grakn \$@; 
+            " > $out/grakn
+        chmod +x $out/grakn
+        cd $out
+        '';
 
     doCheck = true;
 
-    meta = with lib; {
+    meta = with stdenv.lib; {
         description = "Grakn Core: The Knowledge Graph";
         longDescription = ''
             Grakn is a distributed knowledge graph: 
