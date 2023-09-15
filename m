From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] buildMavenPackage: refactor
Date: Fri, 15 Sep 2023 07:59:20 +0000
Message-ID: <255243.patch.d03e80e2537b@nixpkgs.nixlore.dev>
In-Reply-To: <255243@nixpkgs.nixlore.dev>
References: <255243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255243/commits/d03e80e2537bfae06ce57b44448a2d29613e97d7
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apache-maven/build-package.nix            | 37 ++++++++-----------
 1 file changed, 15 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
index 6d990a699add..c9d0157d7b15 100644
--- a/pkgs/development/tools/build-managers/apache-maven/build-package.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
@@ -29,28 +29,21 @@ let
       maven
     ];
 
-    buildPhase =
-      if buildOffline
-      then ''
-        runHook preBuild
-
-        mvn dependency:go-offline -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
-
-        for artifactId in ${builtins.toString manualMvnArtifacts}
-        do
-          echo "downloading manual $artifactId"
-          mvn dependency:get -Dartifact="$artifactId" -Dmaven.repo.local=$out/.m2
-        done
-
-        runHook postBuild
-      ''
-      else ''
-        runHook preBuild
-
-        mvn package -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
-
-        runHook postBuild
-      '';
+    buildPhase = ''
+      runHook preBuild
+    '' + lib.optionalString buildOffline ''
+      mvn dependency:go-offline -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
+
+      for artifactId in ${builtins.toString manualMvnArtifacts}
+      do
+        echo "downloading manual $artifactId"
+        mvn dependency:get -Dartifact="$artifactId" -Dmaven.repo.local=$out/.m2
+      done
+    '' + lib.optionalString (!buildOffline) ''
+      mvn package -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
+    '' + ''
+      runHook postBuild
+    '';
 
     # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
     installPhase = ''
