From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janusgraph: use upstream binary scripts
Date: Tue, 13 Jun 2023 22:01:24 +0000
Message-ID: <237644.patch.4bb6268657b9@nixpkgs.nixlore.dev>
In-Reply-To: <237644@nixpkgs.nixlore.dev>
References: <237644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237644/commits/4bb6268657b9c014cfbc844c3adf1fdfb626a5f4
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/janusgraph/default.nix | 83 ++++++++++++++++-------
 1 file changed, 58 insertions(+), 25 deletions(-)

diff --git a/pkgs/servers/nosql/janusgraph/default.nix b/pkgs/servers/nosql/janusgraph/default.nix
index ea9654a878dc..2f36b0f64a7c 100644
--- a/pkgs/servers/nosql/janusgraph/default.nix
+++ b/pkgs/servers/nosql/janusgraph/default.nix
@@ -1,36 +1,70 @@
-{ lib, stdenv, fetchzip, jdk11, makeWrapper }:
+{ stdenv
+, lib
+, coreutils
+, fetchzip
+, findutils
+, gawk
+, gnugrep
+, gnused
+, jdk11_headless
+, makeWrapper
+}:
 
-stdenv.mkDerivation rec {
+let
+  binPath = lib.makeBinPath [
+    coreutils
+    findutils
+    gawk
+    gnugrep
+    gnused
+  ];
+in
+
+stdenv.mkDerivation (finalAttr: {
   pname = "janusgraph";
   version = "0.6.3";
 
   src = fetchzip {
-    url = "https://github.com/JanusGraph/janusgraph/releases/download/v${version}/janusgraph-${version}.zip";
+    url = "https://github.com/JanusGraph/janusgraph/releases/download/v${finalAttr.version}/janusgraph-${finalAttr.version}.zip";
     sha256 = "sha256-KpGvDfQExU6pHheqmcOFoAhHdF4P+GBQu779h+/L5mE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
-  installPhase = ''
-    mkdir -p $out/bin $out/share/janusgraph
-    install -D $src/lib/*.jar $out/share/janusgraph
-    cd $src
-    find conf scripts -type f -exec install -D {} $out/share/janusgraph/{} \;
-
-    JANUSGRAPH_LIB=$out/share/janusgraph
-    classpath=""
-    # Add the slf4j-log4j12 binding
-    classpath="$classpath":$(find -L $JANUSGRAPH_LIB -name 'slf4j-log4j12*.jar' | sort | tr '\n' ':')
-    # Add the jars in $JANUSGRAPH_LIB that start with "janusgraph"
-    classpath="$classpath":$(find -L $JANUSGRAPH_LIB -name 'janusgraph*.jar' | sort | tr '\n' ':')
-    # Add the remaining jars in $JANUSGRAPH_LIB.
-    classpath="$classpath":$(find -L $JANUSGRAPH_LIB -name '*.jar' \
-                    \! -name 'janusgraph*' \
-                    \! -name 'slf4j-log4j12*.jar' | sort | tr '\n' ':')
-
-    makeWrapper ${jdk11}/bin/java $out/bin/janusgraph-server \
-      --add-flags "-classpath $classpath org.janusgraph.graphdb.server.JanusGraphServer"
-  '';
+  installPhase =
+    ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+
+      cp -r $src/{conf,data,ext,lib,scripts} $out
+      cp $src/bin/janusgraph-server.sh $out/bin/janusgraph-server
+      cp $src/bin/gremlin.sh $out/bin/gremlin
+
+      sed -i '1 a set -o errexit -o pipefail' $out/bin/janusgraph-server
+
+      wrapProgram $out/bin/janusgraph-server \
+        --set JAVA_HOME ${jdk11_headless} \
+        --prefix PATH : ${binPath}
+
+      wrapProgram $out/bin/gremlin \
+        --set JAVA_HOME ${jdk11_headless} \
+        --prefix PATH : ${binPath}
+
+      runHook postInstall
+    '';
+
+  doInstallCheck = true;
+
+  installCheckPhase =
+    ''
+      runHook preInstallCheck
+
+      (export PATH="${binPath}"
+      $out/bin/janusgraph-server config)
+
+      runHook postInstallCheck
+    '';
 
   meta = with lib; {
     description = "An open-source, distributed graph database";
@@ -40,5 +74,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = [ maintainers.ners ];
   };
-}
-
+})
