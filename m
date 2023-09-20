From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] buildMavenPackage: use mvnParameters as before
Date: Wed, 20 Sep 2023 05:33:25 +0000
Message-ID: <256243.patch.85b4f35e4d00@nixpkgs.nixlore.dev>
In-Reply-To: <256243@nixpkgs.nixlore.dev>
References: <256243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256243/commits/85b4f35e4d00453772f8b4fb297a54f70ccd6dbc
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it is not a feature flag and it may break current packages.
---
 .../tools/build-managers/apache-maven/build-package.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/build-package.nix b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
index c9d0157d7b15..e069b5a4daaa 100644
--- a/pkgs/development/tools/build-managers/apache-maven/build-package.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/build-package.nix
@@ -40,7 +40,7 @@ let
         mvn dependency:get -Dartifact="$artifactId" -Dmaven.repo.local=$out/.m2
       done
     '' + lib.optionalString (!buildOffline) ''
-      mvn package -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
+      mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
     '' + ''
       runHook postBuild
     '';
