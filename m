From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] typedb: fixed install- and installCheck-phase
Date: Wed, 02 Jun 2021 09:35:34 +0000
Message-ID: <125350.patch.16a0318811b6@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/16a0318811b63abc3fe1fb079f4c9c272d3b5cd6
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix              | 69 ++++++++++++--------
 pkgs/servers/typedb/typedbWrapper.sh         | 12 ++++
 pkgs/servers/typedb/typedbWrapper.sh_changed | 19 ++++++
 3 files changed, 74 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/servers/typedb/typedbWrapper.sh
 create mode 100644 pkgs/servers/typedb/typedbWrapper.sh_changed

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 33d117c6bfe0..80ac9261315f 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, openjdk, system, fetchzip, fetchurl, server-data ? "~/.typedb_home", server-port ? "1729", server-logs ? "~/.typedb_home/logs" }:
+{ stdenv, lib, openjdk, which, system, fetchzip, fetchurl, server-data ? "~/.typedb_home", server-port ? "1729", server-logs ? "~/.typedb_home/logs" }:
 let
   typedbVersion = "2.1.1";
   systems = {
@@ -33,7 +33,11 @@ let
     < JAVA_BIN=java
     ---
     > JAVA_BIN=${openjdk}/bin/java
-  '';
+    32c32
+    <     which "$'' + "{JAVA_BIN}\" > /dev/null\n"+
+    "---\n"+
+    ">     ${which}/bin/which \"$" + "{JAVA_BIN}\" > /dev/null";
+  
   typedb-properties-patch = ''
     19c19
     < server.data=server/data/
@@ -48,13 +52,21 @@ let
     ---
     > server.port=${server-port}
   '';
-  typedbWrapper = ''
-    [ -z "$TYPEDB_SERVER_DATA" ] && $TYPEDB_SERVER_DATA="${server-data}"
-    [ -z "$TYPEDB_SERVER_LOGS" ] && $TYPEDB_SERVER_LOGS="${server-logs}"
-    [ -z "$TYPEDB_SERVER_PORT" ] && $TYPEDB_SERVER_PORT="${server-port}"
-
-    ../typedb server --data $TYPEDB_SERVER_DATA --logs $TYPEDB_SERVER_LOGS --port $TYPEDB_SERVER_PORT
+  typedb-wrapper-patch = ''
+    3c3
+    <   TYPEDB_SERVER_DATA="__SERVER_DATA__"
+    ---
+    >   TYPEDB_SERVER_DATA="${server-data}"
+    8c8
+    <   TYPEDB_SERVER_LOGS="__SERVER_LOGS__"
+    ---
+    >   TYPEDB_SERVER_LOGS="${server-logs}"
+    13c13
+    <   TYPEDB_SERVER_PORT="__SERVER_PORT__"
+    ---
+    >   TYPEDB_SERVER_PORT="${server-port}"
   '';
+  typedbWrapper = ./typedbWrapper.sh;
 
 in
 stdenv.mkDerivation rec {
@@ -64,37 +76,42 @@ stdenv.mkDerivation rec {
   src = srcFolder;
 
   dontBuild = true;
-  #phases = [unpackPhase installPhase installCheckPhase];
-  unpackPhase = ''
-    echo "here"
-    ls
-    echo "here2"
-    if [[ "${system}" -eq "x86_64-linux" ]]; then
-      tar -xf typedb-all-linux-2.1.1.tar.gz
-    fi # the rest is already unpacked by fetchzip
-  '';
 
+  /* 
+    in preparation for the coming change of properties file parsing
+    allowing for environment variable reading :
+    > echo "${typedb-properties-patch}" > typedb-properties.patch
+    > patch ./server/conf/typedb.properties typedb-properties.patch
+  */
   installPhase = ''
     #patch before install
-    echo "${javaPatch}" > typedb_java.patch
-    # echo "${typedb-properties-patch}" > typedb-properties.patch
-
+    echo '${javaPatch}' > typedb_java.patch
+    echo '${typedb-wrapper-patch}' > typedb_wrapper.patch
     patch ./typedb typedb_java.patch
-    patch ./server/conf/typedb.properties typedb-properties.patch
+
     mkdir $out
     cp -r ./* $out
     mkdir $out/bin
 
-    echo "${typedbWrapper}" > $out/bin/typedb
+    cat ${typedbWrapper} > $out/bin/typedb
+    echo "$out/typedb server --data=\$TYPEDB_SERVER_DATA --logs=\$TYPEDB_SERVER_LOGS --port=\$TYPEDB_SERVER_PORT \"\$@\"" >> $out/bin/typedb
+    patch $out/bin/typedb typedb_wrapper.patch
 
+    chmod u+x $out/bin/typedb
+    rm typedb_java.patch
+    rm typedb_wrapper.patch
   '';
 
   doInstallCheck = true;
   installCheckPhase = ''
-    #$out/typedb --help > /dev/null
-    #res=`$out/typedb client`
-    #echo "--"
-    #echo $res
+    mkdir "$out/server_data"
+    mkdir "$out/server_log"
+    echo "testing server"
+    TYPEDB_SERVER_DATA=$out/server_data TYPEDB_SERVER_LOGS=$out/server_log $out/bin/typedb --help > /dev/null
+    echo "testing client"
+    TYPEDB_SERVER_DATA=$out/server_data TYPEDB_SERVER_LOGS=$out/server_log $out/bin/typedb client --help > /dev/null
+    rm -r $out/server_data
+    rm -r $out/server_log
   '';
   doCheck = true;
 
diff --git a/pkgs/servers/typedb/typedbWrapper.sh b/pkgs/servers/typedb/typedbWrapper.sh
new file mode 100644
index 000000000000..ff1a82e119de
--- /dev/null
+++ b/pkgs/servers/typedb/typedbWrapper.sh
@@ -0,0 +1,12 @@
+if [ -z "$TYPEDB_SERVER_DATA" ]; then
+  TYPEDB_SERVER_DATA="__SERVER_DATA__"
+  mkdir $TYPEDB_SERVER_DATA
+fi;
+if [ -z "$TYPEDB_SERVER_LOGS" ]; then
+  TYPEDB_SERVER_LOGS="__SERVER_LOGS__"
+  mkdir $TYPEDB_SERVER_LOGS
+fi;
+if [ -z "$TYPEDB_SERVER_PORT" ]; then
+  TYPEDB_SERVER_PORT="__SERVER_PORT__"
+fi;
+
diff --git a/pkgs/servers/typedb/typedbWrapper.sh_changed b/pkgs/servers/typedb/typedbWrapper.sh_changed
new file mode 100644
index 000000000000..7d2b1bd43024
--- /dev/null
+++ b/pkgs/servers/typedb/typedbWrapper.sh_changed
@@ -0,0 +1,19 @@
+echo " ====================== here =============== "
+if [ -z "$TYPEDB_SERVER_DATA" ]; then
+  TYPEDB_SERVER_DATA="initialdata"
+  mkdir $TYPEDB_SERVER_DATA
+fi;
+echo " ====================== here =============== "
+if [ -z "$TYPEDB_SERVER_LOGS" ]; then
+  TYPEDB_SERVER_LOGS="initialLogs"
+  mkdir $TYPEDB_SERVER_LOGS
+fi;
+echo " ====================== here =============== "
+if [ -z "$'' + ''TYPEDB_SERVER_PORT" ]; then
+  TYPEDB_SERVER_PORT="initialPort"
+fi;
+
+
+echo " ====================== here =============== "
+ls
+../typedb server --data=$TYPEDB_SERVER_DATA --logs=$TYPEDB_SERVER_LOGS --port=$TYPEDB_SERVER_PORT
