From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] java-language-server: remove unnecessary subdirectory ./m2 from maven-dependencies
Date: Fri, 23 Jul 2021 17:38:32 +0000
Message-ID: <131262.patch.5c376c533f55@nixpkgs.nixlore.dev>
In-Reply-To: <131262@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262/commits/5c376c533f557fc57d2fee01eb79aa9326fe1a16
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/java/java-language-server/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
index 061d37f05323..16df64922e62 100644
--- a/pkgs/development/tools/java/java-language-server/default.nix
+++ b/pkgs/development/tools/java/java-language-server/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     buildPhase = ''
       runHook preBuild
 
-      mvn package -Dmaven.repo.local=$out/.m2 -DskipTests
+      mvn package -Dmaven.repo.local=$out -DskipTests
 
       runHook postBuild
     '';
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     dontConfigure = true;
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-2MVlF3QIWiDvUlnMH4RLi2Od57aoh8zK/OmHqztOnZ4=";
+    outputHash = "sha256-YkcQKmm8oeEH7uyUzV/qGoe4LiI6o5wZ7o69qrO3oCA=";
   };
 
 
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
       --no-man-pages \
       --compress 2
 
-    mvn package --offline -Dmaven.repo.local=${fetchedMavenDeps}/.m2 -DskipTests
+    mvn package --offline -Dmaven.repo.local=${fetchedMavenDeps} -DskipTests
 
     runHook postBuild
   '';
