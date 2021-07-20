From: "David R Connell" <davidconnell12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] neo4j: resolve compgen dependency error
Date: Tue, 20 Jul 2021 20:05:42 +0000
Message-ID: <130857.patch.a9abbd104005@nixpkgs.nixlore.dev>
In-Reply-To: <130857@nixpkgs.nixlore.dev>
References: <130857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130857/commits/a9abbd1040059053e471cb235a32916cc3ae5c0b
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix #130112.
- neo4j was unable to find `compgen` at runtime.
- Need to use `bashInteractive` version of bash since default bash does
not have `compgen`.
- Add a compgen wrapper shell script to pass `compgen` calls to `bash
-c 'compgen "$@"'` in order to run `compgen` outside of a `bash`
shell.

neo4j: remove compgen from global environment
---
 pkgs/servers/nosql/neo4j/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index 9147de6d4a1e..f2aca2c0231c 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, jre, which, gawk }:
+{ lib, stdenv, fetchurl, makeWrapper, jre, which, gawk, bashInteractive }:
 
 with lib;
 
@@ -18,11 +18,18 @@ stdenv.mkDerivation rec {
     cp -R * "$out/share/neo4j"
 
     mkdir -p "$out/bin"
+
+    compgen_wrapper="$out/share/neo4j/bin/compgen"
+    cat > $compgen_wrapper << _EOF_
+    "${bashInteractive}/bin/bash" -c 'compgen "\$@"'
+    _EOF_
+    chmod +x $compgen_wrapper
+
     for NEO4J_SCRIPT in neo4j neo4j-admin neo4j-import cypher-shell
     do
         makeWrapper "$out/share/neo4j/bin/$NEO4J_SCRIPT" \
             "$out/bin/$NEO4J_SCRIPT" \
-            --prefix PATH : "${lib.makeBinPath [ jre which gawk ]}" \
+            --prefix PATH : "${lib.makeBinPath [ jre which gawk ]}:$out/share/neo4j/bin/" \
             --set JAVA_HOME "${jre}"
     done
   '';
