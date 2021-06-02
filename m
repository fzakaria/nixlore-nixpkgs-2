From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] typedb: added passthrough tests
Date: Wed, 02 Jun 2021 09:35:39 +0000
Message-ID: <125350.patch.6a0830e7bfb7@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/6a0830e7bfb76266e57ac52c3ba7bb2fac873c90
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 27 +++++++++++----------------
 pkgs/servers/typedb/tests.nix   | 18 ++++++++++++++++++
 2 files changed, 29 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/servers/typedb/tests.nix

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 558229d012e0..78f7b0dcae2a 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, lib, openjdk, which, system, fetchzip, fetchurl, server-data ? "~/.typedb_home", server-port ? "1729", server-logs ? "~/.typedb_home/logs" }:
+{ stdenv, lib, openjdk, which, system, fetchzip, fetchurl, callPackage
+, server-data ? "~/.typedb_home", server-port ? "1729"
+, server-logs ? "~/.typedb_home/logs" }:
 let
   typedbVersion = "2.1.1";
   systems = {
@@ -53,15 +55,15 @@ let
     > server.port=${server-port}
   '';
   typedb-wrapper-patch = ''
-    3c3
+    2c2
     <   TYPEDB_SERVER_DATA="__SERVER_DATA__"
     ---
     >   TYPEDB_SERVER_DATA="${server-data}"
-    8c8
+    6c6
     <   TYPEDB_SERVER_LOGS="__SERVER_LOGS__"
     ---
     >   TYPEDB_SERVER_LOGS="${server-logs}"
-    13c13
+    10c10
     <   TYPEDB_SERVER_PORT="__SERVER_PORT__"
     ---
     >   TYPEDB_SERVER_PORT="${server-port}"
@@ -94,7 +96,7 @@ stdenv.mkDerivation rec {
     mkdir $out/bin
 
     cat ${typedbWrapper} > $out/bin/typedb
-    echo "$out/typedb server --data=\$TYPEDB_SERVER_DATA --logs=\$TYPEDB_SERVER_LOGS --port=\$TYPEDB_SERVER_PORT \"\$@\"" >> $out/bin/typedb
+    echo "$out/typedb \"\$@\" --data=\$TYPEDB_SERVER_DATA --logs=\$TYPEDB_SERVER_LOGS --port=\$TYPEDB_SERVER_PORT" >> $out/bin/typedb
     patch $out/bin/typedb typedb_wrapper.patch
 
     chmod u+x $out/bin/typedb
@@ -102,17 +104,10 @@ stdenv.mkDerivation rec {
     rm typedb_wrapper.patch
   '';
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    mkdir "$out/server_data"
-    mkdir "$out/server_log"
-    echo "testing server"
-    TYPEDB_SERVER_DATA=$out/server_data TYPEDB_SERVER_LOGS=$out/server_log $out/bin/typedb --help > /dev/null
-    echo "testing client"
-    TYPEDB_SERVER_DATA=$out/server_data TYPEDB_SERVER_LOGS=$out/server_log $out/bin/typedb client --help > /dev/null
-    rm -r $out/server_data
-    rm -r $out/server_log
-  '';
+  passthru.tests = {
+    simple-execution = callPackage ./tests.nix { };
+  };
+
   doCheck = true;
 
   meta = with lib; {
diff --git a/pkgs/servers/typedb/tests.nix b/pkgs/servers/typedb/tests.nix
new file mode 100644
index 000000000000..d9f92e0a9004
--- /dev/null
+++ b/pkgs/servers/typedb/tests.nix
@@ -0,0 +1,18 @@
+{ stdenv, typedb }:
+
+stdenv.mkDerivation {
+  name = "typedb-can-start-server-and-console";
+  meta.timeout = 10;
+  buildCommand = ''
+    mkdir "server_data"
+    mkdir "server_log"
+    echo "testing server"
+    TYPEDB_SERVER_DATA=server_data TYPEDB_SERVER_LOGS=server_log ${typedb}/bin/typedb server --help > /dev/null
+    echo "testing client"
+    TYPEDB_SERVER_DATA=server_data TYPEDB_SERVER_LOGS=server_log ${typedb}/bin/typedb console --help > /dev/null
+    rm -r server_data
+    rm -r server_log
+    # needed for Nix to register the command as successful
+    touch $out
+  '';
+}
