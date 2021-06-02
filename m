From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] typedb: changed implementation to suggestions by roberth
Date: Wed, 02 Jun 2021 09:35:28 +0000
Message-ID: <125350.patch.4cab48987323@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/4cab48987323c7763aaa6755b2abd6a88f54c2ec
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 132 ++++++++++++++++----------------
 1 file changed, 65 insertions(+), 67 deletions(-)

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 1dd94c4b8101..5fc932c1f5ae 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -1,38 +1,53 @@
-{ stdenv, lib, openjdk,typedbHome ? "~/.typedb_home", fetchzip, fetchurl}:
-
-let 
+{ stdenv, lib, openjdk, system, fetchzip, fetchurl, server-data ? "~/.typedb_home", server-port ? "1729", server-logs ? "~/.typedb_home/logs" }:
+let
   typedbVersion = "2.1.1";
-  typedbDirLinux = "typedb-all-linux-${typedbVersion}";
-  typedbDirMac = "typedb-all-mac-${typedbVersion}";
-  typedbDirWindows = "typedb-all-windows-${typedbVersion}";
-  typedbDir = if stdenv.hostPlatform.isWindows then typedbDirWindows
-              else if stdenv.isDarwin          then typedbDirMac
-                                               else typedbDirLinux;
-  linuxSrc = builtins.fetchTarball {
-    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-linux-2.1.1.tar.gz";
-    sha256 = "15nwm2dr68p67c2xcqigs66gd679j1zr72gqv7qxgvflwyvyz8fb";
-  };
-  linuxSrcUrl = fetchurl {
-    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-linux-2.1.1.tar.gz";
-    sha256 = "00wvkiahmrys32ckp6r59bbrzfd7jzsphniyjdj4p9bh7k339gn2";
-  };
-  windowsSrc = fetchzip {
-    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-windows-2.1.1.zip";
-    sha256 = "0vd66gfshkg697z07nhy957mwqzlli4r4pmn67hx58n9mkg024kq";
+  systems = {
+    x86_64-linux = {
+      src = fetchurl {
+        url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-linux-2.1.1.tar.gz";
+        sha256 = "00wvkiahmrys32ckp6r59bbrzfd7jzsphniyjdj4p9bh7k339gn2";
+      };
+      dir = "typedb-all-linux-${typedbVersion}";
+    };
+    x86_64-darwin = {
+      src = fetchzip {
+        url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-mac-2.1.1.zip";
+        sha256 = "16hlfy6kh2rnvcralz206q13mghb0rv8wazpg6q3h324p5rdys54";
+      };
+      dir = "typedb-all-mac-${typedbVersion}";
+    };
+    x86_64-windows = {
+      src = fetchzip {
+        url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-windows-2.1.1.zip";
+        sha256 = "0vd66gfshkg697z07nhy957mwqzlli4r4pmn67hx58n9mkg024kq";
+      };
+      dir = "typedb-all-windows-${typedbVersion}";
+    };
   };
-  macSrc = fetchzip {
-    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-mac-2.1.1.zip";
-    sha256 = "16hlfy6kh2rnvcralz206q13mghb0rv8wazpg6q3h324p5rdys54";
-  };
-  srcFolder = if stdenv.hostPlatform.isWindows then windowsSrc
-              else if stdenv.isDarwin          then macSrc
-                                               else linuxSrcUrl ;
+
+  currentSystem = systems.${system} or throw "unsupported system ${system}";
+  typedbDir = currentSystem.dir;
+  srcFolder = currentSystem.src;
   javaPatch = ''
-        20c20
-        < JAVA_BIN=java
-        ---
-        > JAVA_BIN=${openjdk}/bin/java
-        '';
+    20c20
+    < JAVA_BIN=java
+    ---
+    > JAVA_BIN=${openjdk}/bin/java
+  '';
+  typedb-properties-patch = ''
+    19c19
+    < server.data=server/data/
+    ---
+    > server.data=${server-data}
+    22c22
+    < server.logs=server/logs/
+    ---
+    > server.logs=${server-logs}
+    24c24
+    < server.port=1729
+    ---
+    > server.port=${server-port}
+  '';
 
 in
 stdenv.mkDerivation rec {
@@ -40,60 +55,43 @@ stdenv.mkDerivation rec {
   version = typedbVersion;
 
   src = srcFolder;
-    
-  phases = [ "installPhase" "installCheckPhase" ];
 
-  buildDepends = [ openjdk ];
+  dontBuild = true;
 
   installPhase = ''
-    ls
-    tar -xf typedb-all-linux-2.1.1.tar.gz
-    echo "here"
-    ls -lah 
-    echo "--"
+    if [[ "${system}" -eq "x86_64-linux" ]]; then
+      tar -xf typedb-all-linux-2.1.1.tar.gz
+    fi # the rest is already unpacked by fetchzip
+
     #patch before install
     echo "${javaPatch}" > typedb_java.patch
+    echo "${typedb-properties-patch}" > typedb-properties.patch
     patch ./${typedbDir}/typedb typedb_java.patch
-
+    patch ./${typedbDir}/server/conf/typedb.properties typedb-properties.patch
     mkdir $out
     cp -r ./${typedbDir} $out
-    # add a wrapper script to $out that will move typedb to $typedb
-    # this is necessary because typedb needs a writable environment
-    echo "
-      # on the first start copy everything to typedbHome
-      if [ ! -f ${typedbHome}/typedb ]; then 
-        mkdir -p ${typedbHome}; 
-        cp -r $out/${typedbDir}/* ${typedbHome}; 
-    
-        # correct permissions so that typedb and the user can write there 
-        chmod -R u+rw ${typedbHome}
-        chmod u+x ${typedbHome}/typedb
-      fi; 
-      ${typedbHome}/typedb \$@; 
-    " > $out/typedb
 
-    chmod +x $out/typedb
   '';
 
   doInstallCheck = true;
-  installCheckPhase= ''
-      $out/typedb --help > /dev/null
-      res=`$out/typedb client`
-      echo "--"
-      echo $res
-      '';
+  installCheckPhase = ''
+    $out/typedb --help > /dev/null
+    res=`$out/typedb client`
+    echo "--"
+    echo $res
+  '';
   doCheck = true;
 
   meta = with lib; {
-    description = "TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge.";
+    description = "A distributed knowledge graph, a logical database to organise large and complex networks of data as one body of knowledge";
     longDescription = ''
-        TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge. 
-        TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated 
-        Reasoning when building complex systems. Ultimately, TypeDB serves as the knowledge-base foundation for intelligent systems.
+      TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge. 
+      TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated 
+      Reasoning when building complex systems. Ultimately, TypeDB serves as the knowledge-base foundation for intelligent systems.
     '';
     homepage = "https://www.grakn.ai/";
     license = licenses.gpl3Plus;
-    platforms = platforms.all;
+    platforms = lib.attrNames systems;
     maintainers = [ maintainers.haskie ];
   };
 }
