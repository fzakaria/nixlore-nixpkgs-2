From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] grakn: init at 2.0.0-alpha-9
Date: Mon, 15 Mar 2021 09:37:05 +0000
Message-ID: <116392.patch.6b700e3da483@nixpkgs.nixlore.dev>
In-Reply-To: <116392@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392/commits/6b700e3da4839b54736313e92ca9ca4cbc487832
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/grakn/grakn.nix    | 76 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/servers/grakn/grakn.nix

diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
new file mode 100644
index 000000000000..a4e0da823254
--- /dev/null
+++ b/pkgs/servers/grakn/grakn.nix
@@ -0,0 +1,76 @@
+{ stdenv, lib, openjdk, fetchurl, graknHome ? "~/.grakn_home", fetchzip}:
+
+let graknDirLinux = "grakn-core-all-linux-2.0.0-alpha-9";
+    graknDirMac = "grakn-core-all-mac-2.0.0-alpha-9";
+    graknDirWindows = "grakn-core-all-windows-2.0.0-alpha-9";
+    graknDir = if stdenv.hostPlatform.isWindows then graknDirWindows
+               else if stdenv.isDarwin          then graknDirMac
+                                                else graknDirLinux;
+    linuxSrc = builtins.fetchTarball {
+        url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-linux-2.0.0-alpha-9.tar.gz";
+        sha256 = "04g5n6nhffs1gc8gzmrblz6sv74sgi9c9vk6b3dsh2133zm8h8mk";
+    };
+    windowsSrc = fetchzip {
+        url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-windows-2.0.0-alpha-9.zip";
+        sha256 = "05gzpxwyscj63lqcl2nydfzqq7911a0wai2gm6hzqjqdadl9r363";
+    };
+    macSrc = fetchzip {
+        url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-mac-2.0.0-alpha-9.zip";
+        sha256 = "1w51anjd1gwsjqawjkd6yx4m0z5vd1cryap2i30ysm5jca8afn5j";
+    };
+    srcFolder = if stdenv.hostPlatform.isWindows then windowsSrc
+                else if stdenv.isDarwin          then macSrc
+                                                 else linuxSrc ;
+in
+stdenv.mkDerivation rec {
+    pname = "grakn";
+    version = "2.0.0-alpha-9";
+
+    src = srcFolder;
+
+    buildDepends = [ openjdk ];
+
+    buildPhase = ''
+        graknFile=./${graknDir}/grakn
+        # replace the paths of the grakn boot script with the nix paths
+        sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" $graknFile
+        sed -i "85s#java#${openjdk}/bin/java#" $graknFile
+        sed -i "54s#java#${openjdk}/bin/java#" $graknFile
+        sed -i "79s#java#${openjdk}/bin/java#" $graknFile
+        '';
+    installPhase = ''
+        mkdir $out
+        cp -r ./${graknDir} $out
+        # add a wrapper script to $out that will move grakn to $graknHome
+        # this is necessary because grakn needs a writable environment
+        echo "
+# on the first start copy everything to graknHome
+if [ ! -f ${graknHome}/grakn ]; then 
+    mkdir -p ${graknHome}; 
+    cp -r $out/${graknDir}/* ${graknHome}; 
+    
+    # correct permissions so that grakn and the user can write there 
+    chmod -R u+rw ${graknHome}
+    chmod u+x ${graknHome}/grakn
+fi; 
+${graknHome}/grakn \$@; 
+            " > $out/grakn
+        
+        chmod +x $out/grakn
+        '';
+
+    doCheck = true;
+
+    meta = with lib; {
+        description = "Grakn Core: The Knowledge Graph";
+        longDescription = ''
+            Grakn is a distributed knowledge graph: 
+            a logical database to organise large and 
+            complex networks of data as one body of knowledge.
+        '';
+        homepage = "https://www.grakn.ai/";
+        license = licenses.gpl3Plus;
+        platforms = platforms.all;
+        maintainers = [ maintainers.haskie ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f881a85ccac..fed73c6d33eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16762,6 +16762,8 @@ in
 
   grafana_reporter = callPackage ../servers/monitoring/grafana-reporter { };
 
+  grakn = callPackage ../servers/grakn/grakn.nix { };
+
   gerbera = callPackage ../servers/gerbera { };
 
   gobetween = callPackage ../servers/gobetween { };
