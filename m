From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] buildMavenPackage: rename manualMvnArtifactIds to manualMvnArtifacts
Date: Fri, 15 Sep 2023 07:59:19 +0000
Message-ID: <255243.patch.6e05e49f473d@nixpkgs.nixlore.dev>
In-Reply-To: <255243@nixpkgs.nixlore.dev>
References: <255243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255243/commits/6e05e49f473d43f7db2a147517a90a6b3ff1e860
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/apache-maven/build-package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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
