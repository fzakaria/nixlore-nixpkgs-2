From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maven.buildMavenPackage: rename from javaPackages.mavenfod
Date: Tue, 20 Jun 2023 14:24:31 +0000
Message-ID: <238764.patch.00bc3c531dc3@nixpkgs.nixlore.dev>
In-Reply-To: <238764@nixpkgs.nixlore.dev>
References: <238764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238764/commits/00bc3c531dc3a074717e80dc0914c5e7d390c2d2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/maven-fod.nix   | 56 -------------------
 .../apache-maven/build-package.nix            | 56 +++++++++++++++++++
 .../build-managers/apache-maven/default.nix   |  5 ++
 pkgs/top-level/java-packages.nix              |  2 +-
 4 files changed, 62 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/development/java-modules/maven-fod.nix
 create mode 100644 pkgs/development/tools/build-managers/apache-maven/build-package.nix

diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
deleted file mode 100644
index 5353572af13e..000000000000
--- a/pkgs/development/java-modules/maven-fod.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, stdenv
-, maven
-}:
-
-{ src
-, patches ? [ ]
-, pname
-, version
-, mvnHash ? ""
-, mvnFetchExtraArgs ? { }
-, mvnParameters ? ""
-, ...
-} @args:
-
-# originally extracted from dbeaver
-# created to allow using maven packages in the same style as rust
-
-stdenv.mkDerivation (rec {
-  fetchedMavenDeps = stdenv.mkDerivation ({
-    name = "${pname}-${version}-maven-deps";
-    inherit src patches;
-
-    nativeBuildInputs = [
-      maven
-    ];
-
-    buildPhase = ''
-      mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
-    '';
-
-    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
-    installPhase = ''
-      find $out -type f \( \
-        -name \*.lastUpdated \
-        -o -name resolver-status.properties \
-        -o -name _remote.repositories \) \
-        -delete
-    '';
-
-    # don't do any fixup
-    dontFixup = true;
-    outputHashAlgo = if mvnHash != "" then null else "sha256";
-    outputHashMode = "recursive";
-    outputHash = mvnHash;
-  } // mvnFetchExtraArgs);
-
-  buildPhase = ''
-    runHook preBuild
-
-    mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
-    mvn package --offline "-Dmaven.repo.local=$mvnDeps/.m2" ${mvnParameters}
-
-    runHook postBuild
-  '';
-} // builtins.removeAttrs args [ "mvnFetchExtraArgs" ])
diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
new file mode 100644
index 000000000000..5353572af13e
--- /dev/null
+++ b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, maven
+}:
+
+{ src
+, patches ? [ ]
+, pname
+, version
+, mvnHash ? ""
+, mvnFetchExtraArgs ? { }
+, mvnParameters ? ""
+, ...
+} @args:
+
+# originally extracted from dbeaver
+# created to allow using maven packages in the same style as rust
+
+stdenv.mkDerivation (rec {
+  fetchedMavenDeps = stdenv.mkDerivation ({
+    name = "${pname}-${version}-maven-deps";
+    inherit src patches;
+
+    nativeBuildInputs = [
+      maven
+    ];
+
+    buildPhase = ''
+      mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
+    '';
+
+    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
+    installPhase = ''
+      find $out -type f \( \
+        -name \*.lastUpdated \
+        -o -name resolver-status.properties \
+        -o -name _remote.repositories \) \
+        -delete
+    '';
+
+    # don't do any fixup
+    dontFixup = true;
+    outputHashAlgo = if mvnHash != "" then null else "sha256";
+    outputHashMode = "recursive";
+    outputHash = mvnHash;
+  } // mvnFetchExtraArgs);
+
+  buildPhase = ''
+    runHook preBuild
+
+    mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
+    mvn package --offline "-Dmaven.repo.local=$mvnDeps/.m2" ${mvnParameters}
+
+    runHook postBuild
+  '';
+} // builtins.removeAttrs args [ "mvnFetchExtraArgs" ])
diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index a32d12a35514..4206bc48927d 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , jdk
 , makeWrapper
+, callPackage
 }:
 
 assert jdk != null;
@@ -34,6 +35,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.buildMavenPackage = callPackage ./build-package.nix {
+    maven = finalAttrs.finalPackage;
+  };
+
   meta = with lib; {
     mainProgram = "mvn";
     description = "Build automation tool (used primarily for Java projects)";
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index f4e39fb81086..98567c7b9fca 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -8,7 +8,7 @@ let
   openjfx17 = callPackage ../development/compilers/openjdk/openjfx/17.nix { };
   openjfx19 = callPackage ../development/compilers/openjdk/openjfx/19.nix { };
 
-  mavenfod = callPackage ../development/java-modules/maven-fod.nix { };
+  mavenfod = pkgs.maven.buildMavenPackage;
 
 in {
   inherit mavenfod openjfx11 openjfx15 openjfx17 openjfx19;
