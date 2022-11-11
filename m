From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] janusgraph: 0.6.3 -> 1.0.0-rc2
Date: Fri, 11 Nov 2022 20:38:57 +0000
Message-ID: <200756.patch.ae274736203e@nixpkgs.nixlore.dev>
In-Reply-To: <200756@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756/commits/ae274736203e730d6032ab957837841865a796fe
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/janusgraph/default.nix   |  41 ++++----
 pkgs/servers/nosql/janusgraph/unwrapped.nix | 102 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   1 +
 3 files changed, 122 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/servers/nosql/janusgraph/unwrapped.nix

diff --git a/pkgs/servers/nosql/janusgraph/default.nix b/pkgs/servers/nosql/janusgraph/default.nix
index ea9654a878dc..55fc9fb656e9 100644
--- a/pkgs/servers/nosql/janusgraph/default.nix
+++ b/pkgs/servers/nosql/janusgraph/default.nix
@@ -1,23 +1,25 @@
-{ lib, stdenv, fetchzip, jdk11, makeWrapper }:
+{ stdenv
+, janusgraph-unwrapped
+, makeWrapper
+, jdk
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "janusgraph";
-  version = "0.6.3";
+  inherit (janusgraph-unwrapped) version meta;
 
-  src = fetchzip {
-    url = "https://github.com/JanusGraph/janusgraph/releases/download/v${version}/janusgraph-${version}.zip";
-    sha256 = "sha256-KpGvDfQExU6pHheqmcOFoAhHdF4P+GBQu779h+/L5mE=";
-  };
+  src = janusgraph-unwrapped;
 
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/janusgraph
-    install -D $src/lib/*.jar $out/share/janusgraph
-    cd $src
-    find conf scripts -type f -exec install -D {} $out/share/janusgraph/{} \;
+    cp -r $src/conf $src/scripts $src/lib $out/share/janusgraph
 
-    JANUSGRAPH_LIB=$out/share/janusgraph
+    # Adapted from janusgraph-unwrapped.out/bin/janusgraph-server.sh
+    JANUSGRAPH_LIB=$out/share/janusgraph/lib
     classpath=""
     # Add the slf4j-log4j12 binding
     classpath="$classpath":$(find -L $JANUSGRAPH_LIB -name 'slf4j-log4j12*.jar' | sort | tr '\n' ':')
@@ -28,17 +30,12 @@ stdenv.mkDerivation rec {
                     \! -name 'janusgraph*' \
                     \! -name 'slf4j-log4j12*.jar' | sort | tr '\n' ':')
 
-    makeWrapper ${jdk11}/bin/java $out/bin/janusgraph-server \
+    makeWrapper ${jdk}/bin/java $out/bin/janusgraph-server \
       --add-flags "-classpath $classpath org.janusgraph.graphdb.server.JanusGraphServer"
-  '';
 
-  meta = with lib; {
-    description = "An open-source, distributed graph database";
-    homepage = "https://janusgraph.org/";
-    mainProgram = "janusgraph-server";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.ners ];
-  };
-}
+    makeWrapper ${jdk}/bin/java $out/bin/janusgraph-console \
+      --add-flags "-classpath $classpath org.apache.tinkerpop.gremlin.console.Console"
 
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/servers/nosql/janusgraph/unwrapped.nix b/pkgs/servers/nosql/janusgraph/unwrapped.nix
new file mode 100644
index 000000000000..a8eb7aa23f00
--- /dev/null
+++ b/pkgs/servers/nosql/janusgraph/unwrapped.nix
@@ -0,0 +1,102 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, maven
+, jdk11
+, protobuf
+, protoc-gen-grpc-java
+, unzip
+}:
+
+let
+  pname = "janusgraph-unwrapped";
+  version = "1.0.0-rc2";
+  hash = "sha256-T9SBswO3u0WZfytYTlEqXCrt5Qzb+ATPJ5vnbRCk5GE=";
+  outputHash = "sha256-oUfivy2o1Jvtdrb4xKBhXzenipRvC8ZLciGQnk/8qGs=";
+  fetchedMavenDeps = { pname, src, version, ... }: stdenv.mkDerivation {
+    pname = "${pname}-maven-deps";
+    inherit src version;
+
+    nativeBuildInputs = [
+      (maven.override { jdk = jdk11; })
+      jdk11
+      protobuf
+      protoc-gen-grpc-java
+    ];
+
+    postPatch = ''
+      sed -i 's|<protocArtifact>.*</protocArtifact>|<protocExecutable>${protobuf}/bin/protoc</protocExecutable>|g; /<pluginArtifact>/d' janusgraph-grpc/pom.xml
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      mvn package \
+        -Dmaven.repo.local=$out \
+        -Pjanusgraph-release \
+        -Dmaven.test.failure.ignore=true \
+        -Dgpg.skip=true \
+        -Dadditionalparam=-Xdoclint:none \
+        -DadditionalJOption=-Xdoclint:none
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      find $out -type f \
+        -name \*.lastUpdated -or \
+        -name resolver-status.properties -or \
+        -name _remote.repositories \
+        -delete
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+    dontConfigure = true;
+    outputHashMode = "recursive";
+    inherit outputHash;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+  src = fetchFromGitHub {
+    owner = "JanusGraph";
+    repo = "janusgraph";
+    rev = "v${version}";
+    inherit hash;
+  };
+  fetchedMavenDeps = fetchedMavenDeps finalAttrs;
+
+  inherit (finalAttrs.fetchedMavenDeps) postPatch;
+
+  nativeBuildInputs = finalAttrs.fetchedMavenDeps.nativeBuildInputs ++ [ unzip ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    mvn package \
+        --offline \
+        -Dmaven.repo.local=${finalAttrs.fetchedMavenDeps} \
+        -Pjanusgraph-release \
+        -Dgpg.skip=true \
+        -DskipTests=true \
+        -Dmaven.test.failure.ignore=true
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    unzip -q janusgraph-dist/target/janusgraph-full-*.zip -d $out
+    f=("$out"/*) && mv "$out"/*/* "$out" && rmdir "''${f[@]}"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An open-source, distributed graph database";
+    homepage = "https://janusgraph.org/";
+    mainProgram = "janusgraph-server";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.ners ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a72b5cad5ccd..b6759a4cfef6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25304,6 +25304,7 @@ with pkgs;
 
   janus-gateway = callPackage ../servers/janus-gateway { };
 
+  janusgraph-unwrapped = callPackage ../servers/nosql/janusgraph/unwrapped.nix { };
   janusgraph = callPackage ../servers/nosql/janusgraph { };
 
   jboss = callPackage ../servers/http/jboss { };
