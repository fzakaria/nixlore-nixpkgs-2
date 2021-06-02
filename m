From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] typedb: added wrapper script again to supply options as variables
Date: Wed, 02 Jun 2021 09:35:33 +0000
Message-ID: <125350.patch.9e9146a0235c@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/9e9146a0235c1ce33a3153ea7bf9e254d8a4c167
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 472383a4c6e3..33d117c6bfe0 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -48,6 +48,13 @@ let
     ---
     > server.port=${server-port}
   '';
+  typedbWrapper = ''
+    [ -z "$TYPEDB_SERVER_DATA" ] && $TYPEDB_SERVER_DATA="${server-data}"
+    [ -z "$TYPEDB_SERVER_LOGS" ] && $TYPEDB_SERVER_LOGS="${server-logs}"
+    [ -z "$TYPEDB_SERVER_PORT" ] && $TYPEDB_SERVER_PORT="${server-port}"
+
+    ../typedb server --data $TYPEDB_SERVER_DATA --logs $TYPEDB_SERVER_LOGS --port $TYPEDB_SERVER_PORT
+  '';
 
 in
 stdenv.mkDerivation rec {
@@ -57,23 +64,28 @@ stdenv.mkDerivation rec {
   src = srcFolder;
 
   dontBuild = true;
+  #phases = [unpackPhase installPhase installCheckPhase];
+  unpackPhase = ''
+    echo "here"
+    ls
+    echo "here2"
+    if [[ "${system}" -eq "x86_64-linux" ]]; then
+      tar -xf typedb-all-linux-2.1.1.tar.gz
+    fi # the rest is already unpacked by fetchzip
+  '';
 
   installPhase = ''
-    #echo "here"
-    #ls
-    #echo "here2"
-    #if [[ "${system}" -eq "x86_64-linux" ]]; then
-    #  tar -xf typedb-all-linux-2.1.1.tar.gz
-    #fi # the rest is already unpacked by fetchzip
-
     #patch before install
     echo "${javaPatch}" > typedb_java.patch
-    echo "${typedb-properties-patch}" > typedb-properties.patch
+    # echo "${typedb-properties-patch}" > typedb-properties.patch
+
     patch ./typedb typedb_java.patch
     patch ./server/conf/typedb.properties typedb-properties.patch
     mkdir $out
     cp -r ./* $out
+    mkdir $out/bin
 
+    echo "${typedbWrapper}" > $out/bin/typedb
 
   '';
 
