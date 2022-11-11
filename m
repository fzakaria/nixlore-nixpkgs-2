From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hugegraph: init at 1.0.0
Date: Fri, 11 Nov 2022 20:38:58 +0000
Message-ID: <200756.patch.70ccb12d96fd@nixpkgs.nixlore.dev>
In-Reply-To: <200756@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756/commits/70ccb12d96fd069124774f3a2a56473acf7b33f2
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/hugegraph/default.nix   | 37 ++++++++
 pkgs/servers/nosql/hugegraph/unwrapped.nix | 99 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  3 +
 3 files changed, 139 insertions(+)
 create mode 100644 pkgs/servers/nosql/hugegraph/default.nix
 create mode 100644 pkgs/servers/nosql/hugegraph/unwrapped.nix

diff --git a/pkgs/servers/nosql/hugegraph/default.nix b/pkgs/servers/nosql/hugegraph/default.nix
new file mode 100644
index 000000000000..4504805d17af
--- /dev/null
+++ b/pkgs/servers/nosql/hugegraph/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, hugegraph-unwrapped
+, makeWrapper
+, jdk
+}:
+
+stdenv.mkDerivation {
+  pname = "hugegraph";
+  inherit (hugegraph-unwrapped) version meta;
+
+  src = hugegraph-unwrapped;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/hugegraph
+    cp -r $src/lib $src/conf $src/scripts $out/share/hugegraph
+
+    # Adapted from hugegraph-unwrapped.out/bin/hugegraph-server.sh
+    LIB=$out/share/hugegraph/lib
+    # Add the slf4j-log4j12 binding
+    CP=$(find -L $LIB -name 'log4j-slf4j-impl*.jar' | sort | tr '\n' ':')
+    # Add the jars in lib that start with "hugegraph"
+    CP="$CP":$(find -L $LIB -name 'hugegraph*.jar' | sort | tr '\n' ':')
+    # Add the remaining jars in lib.
+    CP="$CP":$(find -L $LIB -name '*.jar' \
+                    \! -name 'hugegraph*' \
+                    \! -name 'log4j-slf4j-impl*.jar' | sort | tr '\n' ':')
+
+    makeWrapper ${jdk}/bin/java $out/bin/hugegraph-server \
+      --add-flags "-classpath $CP com.baidu.hugegraph.dist.HugeGraphServer"
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/servers/nosql/hugegraph/unwrapped.nix b/pkgs/servers/nosql/hugegraph/unwrapped.nix
new file mode 100644
index 000000000000..4cc1fe675382
--- /dev/null
+++ b/pkgs/servers/nosql/hugegraph/unwrapped.nix
@@ -0,0 +1,99 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, maven
+, jdk11
+, protobuf
+}:
+
+let
+  pname = "hugegraph-unwrapped";
+  version = "1.0.0";
+  hash = "sha256-NXO/4z1/smKDtJ54LWMUBYAaeQSo9DLE5muZ/nEglvw=";
+  outputHash = "sha256-5b2tH7JV+GZBVhR4hPGhBcffJph3P5djbo9zz/Mx4hc=";
+  swaggerUiVersion = "4.15.5";
+  fetchedMavenDeps = { pname, src, version, ... }: stdenv.mkDerivation {
+    pname = "${pname}-maven-deps";
+    inherit src version;
+
+    nativeBuildInputs = [
+      (maven.override { jdk = jdk11; })
+      jdk11
+      protobuf
+    ];
+
+    postPatch = ''
+      sed -i 's|<protocArtifact>.*</protocArtifact>|<protocExecutable>${protobuf}/bin/protoc</protocExecutable>|g' hugegraph-core/pom.xml
+      sed -i '/wget /d' hugegraph-dist/pom.xml
+      sed -i '/tar zxvf /d' hugegraph-dist/pom.xml
+      cp -r ${fetchFromGitHub {
+        owner = "swagger-api";
+        repo = "swagger-ui";
+        rev = "v${swaggerUiVersion}";
+        hash = "sha256-cadQhmgOdIGhuH2YCN+6D00KN4vfXrAE1PeyUsC0ppw=";
+      }} hugegraph-dist/swagger-ui-${swaggerUiVersion}
+      chmod +w -R hugegraph-dist/swagger-ui-${swaggerUiVersion}
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      mvn package -Dmaven.repo.local=$out -DskipTests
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
+    owner = "apache";
+    repo = "incubator-hugegraph";
+    rev = "${version}";
+    inherit hash;
+  };
+  fetchedMavenDeps = fetchedMavenDeps finalAttrs;
+
+  inherit (finalAttrs.fetchedMavenDeps) nativeBuildInputs postPatch;
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    mvn package --offline -Dmaven.repo.local=${finalAttrs.fetchedMavenDeps} -DskipTests
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # we don't know what the name of the bin directory is:
+    #  - when using a binary release, it will be 'hugegraph-<version>'
+    #  - when built from unstable source code, it will be 'apache-hugegraph-incubating-<version>'
+    mv $(ls -d *hugegraph*/bin | xargs dirname | head -n1) $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A graph database with high performance and scalability";
+    homepage = "https://hugegraph.apache.org/";
+    mainProgram = "hugegraph-server";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.ners ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6759a4cfef6..d1575616e0af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25265,6 +25265,9 @@ with pkgs;
 
   https-dns-proxy = callPackage ../servers/dns/https-dns-proxy { };
 
+  hugegraph-unwrapped = callPackage ../servers/nosql/hugegraph/unwrapped.nix { };
+  hugegraph = callPackage ../servers/nosql/hugegraph { };
+
   hydron = callPackage ../servers/hydron { };
 
   hyprspace = callPackage ../applications/networking/hyprspace {
