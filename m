From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fetchMvnDeps: init
Date: Wed, 20 Sep 2023 05:33:27 +0000
Message-ID: <256243.patch.3ea8bf5e1064@nixpkgs.nixlore.dev>
In-Reply-To: <256243@nixpkgs.nixlore.dev>
References: <256243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256243/commits/3ea8bf5e10649ec8407b0229689fb832d9ffd22b
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/apache-maven/default.nix   |  9 +-
 .../apache-maven/fetch-mvn-dependencies.nix   | 83 +++++++++++++++++++
 .../language-servers/lemminx/default.nix      | 31 ++++---
 3 files changed, 110 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/apache-maven/fetch-mvn-dependencies.nix

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index 5ed41717f3da..70b18177b6bb 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -35,8 +35,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.buildMavenPackage = callPackage ./build-package.nix {
-    maven = finalAttrs.finalPackage;
+  passthru = {
+    buildMavenPackage = callPackage ./build-package.nix {
+      maven = finalAttrs.finalPackage;
+    };
+    fetchMvnDeps = callPackage ./fetch-mvn-dependencies.nix {
+      maven = finalAttrs.finalPackage;
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/development/tools/build-managers/apache-maven/fetch-mvn-dependencies.nix b/pkgs/development/tools/build-managers/apache-maven/fetch-mvn-dependencies.nix
new file mode 100644
index 000000000000..80bbd4747acf
--- /dev/null
+++ b/pkgs/development/tools/build-managers/apache-maven/fetch-mvn-dependencies.nix
@@ -0,0 +1,83 @@
+{ lib
+, stdenv
+, maven
+}:
+
+{ name ? "mvn-deps"
+, src ? null
+, srcs ? [ ]
+, patches ? [ ]
+, sourceRoot ? ""
+, mvnDepsParameters ? ""
+, manualMvnArtifacts ? [ ]
+, nativeBuildInputs ? [ ]
+, ...
+} @args:
+
+# originally extracted from dbeaver
+# created to allow using maven packages in the same style as rust
+
+let
+  hash_ =
+    if args ? hash then
+      {
+        outputHashAlgo = if args.hash == "" then "sha256" else null;
+        outputHash = args.hash;
+        outputHashMode = "recursive";
+      }
+    else if args ? sha256 then {
+      outputHashAlgo = "sha256";
+      outputHash = args.sha256;
+      outputHashMode = "recursive";
+    }
+    else throw "fetchMvnDeps requires a hash for ${name}";
+in
+stdenv.mkDerivation ({
+  inherit name src sourceRoot patches;
+
+  nativeBuildInputs = [
+    maven
+  ] ++ nativeBuildInputs;
+
+  buildPhase = ''
+    runHook preBuild
+
+    if [[ ! -f pom.xml ]]; then
+      echo
+      echo "ERROR: The pom.xml file doesn't exist"
+      echo
+      echo "pom.xml is needed to download all dependencies"
+      echo
+
+      exit 1
+    fi
+
+    mvn dependency:go-offline -Dmaven.repo.local=$out/.m2 -Dproject.build.outputTimestamp=1970-01-01T00:00:00Z -U ${mvnDepsParameters}
+
+    for artifactId in ${builtins.toString manualMvnArtifacts}
+    do
+      echo "downloading manual $artifactId"
+      mvn dependency:get -Dartifact="$artifactId" -Dmaven.repo.local=$out/.m2
+    done
+
+    runHook postBuild
+  '';
+
+  # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+  installPhase = ''
+    runHook preInstall
+
+    find $out -type f \( \
+      -name \*.lastUpdated \
+      -o -name resolver-status.properties \
+      -o -name _remote.repositories \) \
+      -delete
+
+    runHook postInstall
+  '';
+
+  # don't do any fixup
+  dontFixup = true;
+
+  inherit (hash_) outputHashAlgo outputHash outputHashMode;
+} // builtins.removeAttrs args [ "name" "sha256" "mvnDepsParameters" "manualMvnArtifacts" "nativeBuildInputs" ])
diff --git a/pkgs/development/tools/language-servers/lemminx/default.nix b/pkgs/development/tools/language-servers/lemminx/default.nix
index fcd9f701c858..330a1652ea65 100644
--- a/pkgs/development/tools/language-servers/lemminx/default.nix
+++ b/pkgs/development/tools/language-servers/lemminx/default.nix
@@ -1,8 +1,8 @@
 {
-  lib, fetchFromGitHub, makeWrapper, jre, maven
+  lib, fetchFromGitHub, makeWrapper, jre, maven, stdenv
 }:
 
-maven.buildMavenPackage rec {
+stdenv.mkDerivation rec {
   pname = "lemminx";
   version = "0.27.0";
 
@@ -13,6 +13,16 @@ maven.buildMavenPackage rec {
     hash = "sha256-8pHTfncM7N+IGB6NHQOZBqBKs6xKol9pvLDAbKTpPw4=";
   };
 
+  mavenDeps = maven.fetchMvnDeps {
+    inherit src;
+    hash = "sha256-sIiCp1AorVQXt13Tq0vw9jGioG3zcQMqqKS/Q0Tf4MQ=";
+    mvnDepsParameters = "-Dmaven.gitcommitid.skip=true";
+    manualMvnArtifacts = [
+    "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
+    "org.junit.platform:junit-platform-launcher:1.10.0"
+    ];
+  };
+
   prePatch = ''
   cat > ./org.eclipse.lemminx/src/main/resources/git.properties << EOF
   git.build.version=${version}-
@@ -22,20 +32,19 @@ maven.buildMavenPackage rec {
   EOF
   '';
 
-  mvnHash = "sha256-sIiCp1AorVQXt13Tq0vw9jGioG3zcQMqqKS/Q0Tf4MQ=";
+  buildPhase = ''
+    mvn package -o -nsu -Dmaven.repo.local="${mavenDeps}/.m2" \
+      -Dproject.build.outputTimestamp=1980-01-01T00:00:02Z \
+      -Dmaven.gitcommitid.skip=true \
+      -Dtest='!XMLValidationCommandTest' \
+  '';
 
-  buildOffline = true;
-  mvnDepsParameters = "-Dmaven.gitcommitid.skip=true";
-  mvnParameters = "-Dmaven.gitcommitid.skip=true -Dtest='!XMLValidationCommandTest, !XMLValidationExternalResourcesBasedOnDTDTest, !XMLSchemaPublishDiagnosticsTest'";
+  #mvnParameters = "-Dmaven.gitcommitid.skip=true -Dtest='!XMLValidationCommandTest, !XMLValidationExternalResourcesBasedOnDTDTest, !XMLSchemaPublishDiagnosticsTest'";
 
   # not needed for lemminx because we will disable tests as they are depending
   # on the .git folder which makes the package not deterministic. Just here
   # to showcase the usage.
 
-  manualMvnArtifacts = [
-    "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
-    "org.junit.platform:junit-platform-launcher:1.10.0"
-  ];
 
   installPhase = ''
     runHook preInstall
@@ -51,7 +60,7 @@ maven.buildMavenPackage rec {
     runHook postInstall
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper maven ];
 
   meta = with lib; {
     description = "XML Language Server";
