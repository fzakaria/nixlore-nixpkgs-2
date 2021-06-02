From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] typedb: add typedb to all-packages and completed install/patch procedure
Date: Wed, 02 Jun 2021 09:35:21 +0000
Message-ID: <125350.patch.1ce0419223c0@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/1ce0419223c0901c619b9990bafd814bcd0f3f69
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix       | 85 +++++++++++++++++++++++++++
 pkgs/servers/typedb/typedb.nix        | 78 ------------------------
 pkgs/servers/typedb/typedb_java.patch |  4 --
 pkgs/top-level/all-packages.nix       |  2 +
 4 files changed, 87 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/servers/typedb/default.nix
 delete mode 100644 pkgs/servers/typedb/typedb.nix
 delete mode 100644 pkgs/servers/typedb/typedb_java.patch

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
new file mode 100644
index 000000000000..abafdc239324
--- /dev/null
+++ b/pkgs/servers/typedb/default.nix
@@ -0,0 +1,85 @@
+{ stdenv, lib, openjdk, fetchurl, typedbHome ? "~/.typedb_home", fetchzip}:
+
+let 
+  typedbVersion = "2.1.1";
+  typedbDirLinux = "typedb-all-linux-${typedbVersion}";
+  typedbDirMac = "typedb-all-mac-${typedbVersion}";
+  typedbDirWindows = "typedb-all-windows-${typedbVersion}";
+  typedbDir = if stdenv.hostPlatform.isWindows then typedbDirWindows
+              else if stdenv.isDarwin          then typedbDirMac
+                                               else typedbDirLinux;
+  linuxSrc = builtins.fetchTarball {
+    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-linux-2.1.1.tar.gz";
+    sha256 = "15nwm2dr68p67c2xcqigs66gd679j1zr72gqv7qxgvflwyvyz8fb";
+  };
+  windowsSrc = fetchzip {
+    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-windows-2.1.1.zip";
+    sha256 = "0vd66gfshkg697z07nhy957mwqzlli4r4pmn67hx58n9mkg024kq";
+  };
+  macSrc = fetchzip {
+    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-mac-2.1.1.zip";
+    sha256 = "16hlfy6kh2rnvcralz206q13mghb0rv8wazpg6q3h324p5rdys54";
+  };
+  srcFolder = if stdenv.hostPlatform.isWindows then windowsSrc
+              else if stdenv.isDarwin          then macSrc
+                                               else linuxSrc ;
+  javaPatch = ''
+        20c20
+        < JAVA_BIN=java
+        ---
+        > JAVA_BIN=${openjdk}/bin/java
+        '';
+
+in
+stdenv.mkDerivation rec {
+  pname = "typedb";
+  version = typedbVersion;
+
+  src = srcFolder;
+    
+  phases = [ "buildPhase" "installPhase" ];
+
+  buildDepends = [ openjdk ];
+
+  buildPhase = ''
+    #patch after unpack
+    echo "${javaPatch}" > typedb_java.patch
+    patch ./${typedbDir}/typedb typedb_java.patch
+  '';
+
+  installPhase = ''
+    mkdir $out
+    cp -r ./${typedbDir} $out
+    # add a wrapper script to $out that will move typedb to $typedb
+    # this is necessary because typedb needs a writable environment
+    echo "
+      # on the first start copy everything to typedbHome
+      if [ ! -f ${typedbHome}/typedb ]; then 
+        mkdir -p ${typedbHome}; 
+        cp -r $out/${typedbDir}/* ${typedbHome}; 
+    
+        # correct permissions so that typedb and the user can write there 
+        chmod -R u+rw ${typedbHome}
+        chmod u+x ${typedbHome}/typedb
+      fi; 
+      ${typedbHome}/typedb \$@; 
+    " > $out/typedb
+
+    chmod +x $out/typedb
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge.";
+    longDescription = ''
+        TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge. 
+        TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated 
+        Reasoning when building complex systems. Ultimately, TypeDB serves as the knowledge-base foundation for intelligent systems.
+    '';
+    homepage = "https://www.grakn.ai/";
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
+    maintainers = [ maintainers.haskie ];
+  };
+}
diff --git a/pkgs/servers/typedb/typedb.nix b/pkgs/servers/typedb/typedb.nix
deleted file mode 100644
index 01767ba67c01..000000000000
--- a/pkgs/servers/typedb/typedb.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv, lib, openjdk, fetchurl, typedbHome ? "~/.typedb_home", fetchzip}:
-
-let 
-  typedbVersion = "2.1.1";
-  typedbDirLinux = "typedb-all-linux-${typedbVersion}";
-  typedbDirMac = "typedb-all-mac-${typedbVersion}";
-  typedbDirWindows = "typedb-all-windows-${typedbVersion}";
-  typedbDir = if stdenv.hostPlatform.isWindows then typedbDirWindows
-              else if stdenv.isDarwin          then typedbDirMac
-                                               else typedbDirLinux;
-  linuxSrc = builtins.fetchTarball {
-    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-linux-2.1.1.tar.gz";
-    sha256 = "c2be34c63c70a54b64933e5a78f597a7b99fd74a259b3b9918dae70a559c9b03";
-  };
-  windowsSrc = fetchzip {
-    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-windows-2.1.1.zip";
-    sha256 = "781201deacc9a2d2e131b65e9249a4f4635e4f491eda03fe49e64da8dd33a66d";
-  };
-  macSrc = fetchzip {
-    url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-mac-2.1.1.zip";
-    sha256 = "a468df72b9440c38b079f72b8e76060bbe3a0236407caa32db360b388d77149a";
-  };
-  srcFolder = if stdenv.hostPlatform.isWindows then windowsSrc
-              else if stdenv.isDarwin          then macSrc
-                                               else linuxSrc ;
-
-in
-stdenv.mkDerivation rec {
-  pname = "typedb";
-  version = typedbVersion;
-
-  src = srcFolder;
-  
-
-  buildDepends = [ openjdk ];
-
-  unpackPhase = ''
-        sed -i "s%/path/to/java%${openjdk}/bin/java%g" ./typedb_java.patch 
-      '';
-
-  patches = [ ./typedb_java.patch ];
-
-  installPhase = ''
-    mkdir $out
-    cp -r ./${typedbDir} $out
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
-
-    chmod +x $out/typedb
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge.";
-    longDescription = ''
-        TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge. 
-        TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated 
-        Reasoning when building complex systems. Ultimately, TypeDB serves as the knowledge-base foundation for intelligent systems.
-    '';
-    homepage = "https://www.grakn.ai/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.all;
-    maintainers = [ maintainers.haskie ];
-  };
-}
diff --git a/pkgs/servers/typedb/typedb_java.patch b/pkgs/servers/typedb/typedb_java.patch
deleted file mode 100644
index 5ae79b204b83..000000000000
--- a/pkgs/servers/typedb/typedb_java.patch
+++ /dev/null
@@ -1,4 +0,0 @@
-20c20
-< JAVA_BIN=java
----
-> JAVA_BIN=/path/to/java
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dcf97a211de..432b1d7d6486 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28880,6 +28880,8 @@ in
 
   trigger = callPackage ../games/trigger { };
 
+  typedb = callPackage ../servers/typedb { };
+
   typespeed = callPackage ../games/typespeed { };
 
   uchess = callPackage ../games/uchess {
