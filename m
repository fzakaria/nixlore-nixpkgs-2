From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] chore: add comment on manual mvn artifacts
Date: Wed, 20 Sep 2023 05:33:23 +0000
Message-ID: <256243.patch.1c164c931f63@nixpkgs.nixlore.dev>
In-Reply-To: <256243@nixpkgs.nixlore.dev>
References: <256243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256243/commits/1c164c931f63e2a3be90cfb1fa12d3b0da8b7e1d
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/apache-maven/build-package.nix  | 4 ++--
 .../tools/language-servers/lemminx/default.nix           | 9 +++++++--
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
index f083095a97bc..6d990a699add 100644
--- a/pkgs/development/tools/build-managers/apache-maven/build-package.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
@@ -12,7 +12,7 @@
 , mvnHash ? ""
 , mvnFetchExtraArgs ? { }
 , mvnDepsParameters ? ""
-, manualMvnArtifactIds ? [ ]
+, manualMvnArtifacts ? [ ]
 , mvnParameters ? ""
 , ...
 } @args:
@@ -36,7 +36,7 @@ let
 
         mvn dependency:go-offline -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
 
-        for artifactId in ${builtins.toString manualMvnArtifactIds}
+        for artifactId in ${builtins.toString manualMvnArtifacts}
         do
           echo "downloading manual $artifactId"
           mvn dependency:get -Dartifact="$artifactId" -Dmaven.repo.local=$out/.m2
diff --git a/pkgs/development/tools/language-servers/lemminx/default.nix b/pkgs/development/tools/language-servers/lemminx/default.nix
index e7d90716bdb3..ed39131d5105 100644
--- a/pkgs/development/tools/language-servers/lemminx/default.nix
+++ b/pkgs/development/tools/language-servers/lemminx/default.nix
@@ -19,9 +19,14 @@ maven.buildMavenPackage rec {
   buildOffline = true;
   mvnDepsParameters = "-Dmaven.gitcommitid.skip=true";
   mvnParameters = "-Dmaven.gitcommitid.skip=true -DskipTests";
-  #manualMvnArtifactIds = [
+
+  # not needed for lemminx because we will disable tests as they are depending
+  # on the .git folder which makes the package not deterministic. Just here
+  # to showcase the usage.
+
+  #manualMvnArtifacts = [
   #  "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
-  #  "org.junit.platform:junit-platform-launcher:1.9.3"
+  #  "org.junit.platfo:rm:junit-platform-launcher:1.9.3"
   #];
 
   installPhase = ''
