From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] grakn: refactored buildPhase as per pull/116334#discussion_r593939942
Date: Mon, 15 Mar 2021 09:37:06 +0000
Message-ID: <116392.patch.3c06ab37cc7b@nixpkgs.nixlore.dev>
In-Reply-To: <116392@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392/commits/3c06ab37cc7bd318749b02bb60b33fcbe97fccce
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/grakn/grakn.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
index a4e0da823254..d8811703bc1b 100644
--- a/pkgs/servers/grakn/grakn.nix
+++ b/pkgs/servers/grakn/grakn.nix
@@ -33,10 +33,10 @@ stdenv.mkDerivation rec {
     buildPhase = ''
         graknFile=./${graknDir}/grakn
         # replace the paths of the grakn boot script with the nix paths
-        sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" $graknFile
-        sed -i "85s#java#${openjdk}/bin/java#" $graknFile
-        sed -i "54s#java#${openjdk}/bin/java#" $graknFile
-        sed -i "79s#java#${openjdk}/bin/java#" $graknFile
+        sed -i "20s#^JAVA_BIN=java\$#JAVA_BIN=${openjdk}/bin/java#" ${graknDir}/grakn
+        sed -i "85s#java#${openjdk}/bin/java#" ${graknDir}/grakn
+        sed -i "54s#java#${openjdk}/bin/java#" ${graknDir}/grakn
+        sed -i "79s#java#${openjdk}/bin/java#" ${graknDir}/grakn
         '';
     installPhase = ''
         mkdir $out
