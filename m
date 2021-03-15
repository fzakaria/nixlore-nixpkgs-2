From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] grakn: secured buildPhase by using awk so it doesn't fail silently
Date: Mon, 15 Mar 2021 09:37:09 +0000
Message-ID: <116392.patch.305414489278@nixpkgs.nixlore.dev>
In-Reply-To: <116392@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392/commits/3054144892785be9e76c912f47654742761222fa
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 9                            | 78 ------------------------------------
 pkgs/servers/grakn/grakn.nix |  9 +++--
 2 files changed, 5 insertions(+), 82 deletions(-)
 delete mode 100644 9

diff --git a/9 b/9
deleted file mode 100644
index 75a7b3929bbc..000000000000
--- a/9
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv, lib, openjdk, fetchurl, graknHome ? "~/.grakn_home", fetchzip}:
-
-let 
-  graknVersion = "2.0.0-alpha-9";
-  graknDirLinux = "grakn-core-all-linux-${graknVersion}";
-  graknDirMac = "grakn-core-all-mac-${graknVersion}";
-  graknDirWindows = "grakn-core-all-windows-${graknVersion}";
-  graknDir = if stdenv.hostPlatform.isWindows then graknDirWindows
-             else if stdenv.isDarwin          then graknDirMac
-                                              else graknDirLinux;
-  linuxSrc = builtins.fetchTarball {
-    url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-linux-2.0.0-alpha-9.tar.gz";
-    sha256 = "04g5n6nhffs1gc8gzmrblz6sv74sgi9c9vk6b3dsh2133zm8h8mk";
-  };
-  windowsSrc = fetchzip {
-    url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-windows-2.0.0-alpha-9.zip";
-    sha256 = "05gzpxwyscj63lqcl2nydfzqq7911a0wai2gm6hzqjqdadl9r363";
-  };
-  macSrc = fetchzip {
-    url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-mac-2.0.0-alpha-9.zip";
-    sha256 = "1w51anjd1gwsjqawjkd6yx4m0z5vd1cryap2i30ysm5jca8afn5j";
-  };
-  srcFolder = if stdenv.hostPlatform.isWindows then windowsSrc
-              else if stdenv.isDarwin          then macSrc
-                                               else linuxSrc ;
-in
-stdenv.mkDerivation rec {
-  pname = "grakn";
-  version = graknVersion;
-
-  src = srcFolder;
-
-  buildDepends = [ openjdk ];
-
-  buildPhase = ''
-    graknFile=./${graknDir}/grakn
-    # replace the paths of the grakn boot script with the nix paths
-    sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" ${graknDir}/grakn
-    sed -i "85s#java#${openjdk}/bin/java#" ${graknDir}/grakn
-    sed -i "54s#java#${openjdk}/bin/java#" ${graknDir}/grakn
-    sed -i "79s#java#${openjdk}/bin/java#" ${graknDir}/grakn
-  '';
-  installPhase = ''
-    mkdir $out
-    cp -r ./${graknDir} $out
-    # add a wrapper script to $out that will move grakn to $graknHome
-    # this is necessary because grakn needs a writable environment
-    echo "
-      # on the first start copy everything to graknHome
-      if [ ! -f ${graknHome}/grakn ]; then 
-        mkdir -p ${graknHome}; 
-        cp -r $out/${graknDir}/* ${graknHome}; 
-    
-        # correct permissions so that grakn and the user can write there 
-        chmod -R u+rw ${graknHome}
-        chmod u+x ${graknHome}/grakn
-      fi; 
-      ${graknHome}/grakn \$@; 
-    " > $out/grakn
-      
-    chmod +x $out/grakn
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Grakn Core: The Knowledge Graph";
-    longDescription = ''
-      Grakn is a distributed knowledge graph: 
-      a logical database to organise large and 
-      complex networks of data as one body of knowledge.
-    '';
-    homepage = "https://www.grakn.ai/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = [ maintainers.haskie ];
-  };
-}
diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
index 75a7b3929bbc..3d48e3931443 100644
--- a/pkgs/servers/grakn/grakn.nix
+++ b/pkgs/servers/grakn/grakn.nix
@@ -23,6 +23,9 @@ let
   srcFolder = if stdenv.hostPlatform.isWindows then windowsSrc
               else if stdenv.isDarwin          then macSrc
                                                else linuxSrc ;
+  javaBinPatch = ''NR==20 { rep = gsub(/^JAVA_BIN=java$/,"JAVA_BIN=${openjdk}/bin/java"); }'';
+  javaPatches = ''NR~/85|54|79/ { rep+=gsub(/java/,"${openjdk}/bin/java"); }''; 
+
 in
 stdenv.mkDerivation rec {
   pname = "grakn";
@@ -35,10 +38,8 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     graknFile=./${graknDir}/grakn
     # replace the paths of the grakn boot script with the nix paths
-    sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" ${graknDir}/grakn
-    sed -i "85s#java#${openjdk}/bin/java#" ${graknDir}/grakn
-    sed -i "54s#java#${openjdk}/bin/java#" ${graknDir}/grakn
-    sed -i "79s#java#${openjdk}/bin/java#" ${graknDir}/grakn
+    awk -i inplace '${javaBinPatch} 1 {print $0} END {exit(rep==1?0:1); }' ${graknDir}/grakn
+    awk -i inplace 'BEGIN {rep = 0;} ${javaPatches} 1 {print $0} END { print rep; exit(rep==3?0:1); }' ${graknDir}/grakn
   '';
   installPhase = ''
     mkdir $out
