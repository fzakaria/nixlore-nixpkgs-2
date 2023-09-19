From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchMvnDeps: init
Date: Tue, 19 Sep 2023 20:04:17 +0000
Message-ID: <256176.patch.4fcbbceb87f6@nixpkgs.nixlore.dev>
In-Reply-To: <256176@nixpkgs.nixlore.dev>
References: <256176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256176/commits/4fcbbceb87f65d3a40562c1c234d74b1a480660b
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/apache-maven/default.nix   |  9 +-
 .../apache-maven/fetch-mvn-dependencies.nix   | 83 +++++++++++++++++++
 2 files changed, 90 insertions(+), 2 deletions(-)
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
