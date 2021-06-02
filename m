From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] implemented fix suggested by roberth
Date: Wed, 02 Jun 2021 09:35:30 +0000
Message-ID: <125350.patch.4e28da1c7805@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/4e28da1c7805533ac824137afb4df74e831ca816
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 5fc932c1f5ae..472383a4c6e3 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -25,7 +25,7 @@ let
     };
   };
 
-  currentSystem = systems.${system} or throw "unsupported system ${system}";
+  currentSystem = systems.${system} or (throw "unsupported system ${system}");
   typedbDir = currentSystem.dir;
   srcFolder = currentSystem.src;
   javaPatch = ''
@@ -59,26 +59,30 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
-    if [[ "${system}" -eq "x86_64-linux" ]]; then
-      tar -xf typedb-all-linux-2.1.1.tar.gz
-    fi # the rest is already unpacked by fetchzip
+    #echo "here"
+    #ls
+    #echo "here2"
+    #if [[ "${system}" -eq "x86_64-linux" ]]; then
+    #  tar -xf typedb-all-linux-2.1.1.tar.gz
+    #fi # the rest is already unpacked by fetchzip
 
     #patch before install
     echo "${javaPatch}" > typedb_java.patch
     echo "${typedb-properties-patch}" > typedb-properties.patch
-    patch ./${typedbDir}/typedb typedb_java.patch
-    patch ./${typedbDir}/server/conf/typedb.properties typedb-properties.patch
+    patch ./typedb typedb_java.patch
+    patch ./server/conf/typedb.properties typedb-properties.patch
     mkdir $out
-    cp -r ./${typedbDir} $out
+    cp -r ./* $out
+
 
   '';
 
   doInstallCheck = true;
   installCheckPhase = ''
-    $out/typedb --help > /dev/null
-    res=`$out/typedb client`
-    echo "--"
-    echo $res
+    #$out/typedb --help > /dev/null
+    #res=`$out/typedb client`
+    #echo "--"
+    #echo $res
   '';
   doCheck = true;
 
