From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] javaPackages.mavenfod: make maven parameters configurable
Date: Fri, 25 Mar 2022 18:05:42 +0000
Message-ID: <165776.patch.c0a5e3ee41ed@nixpkgs.nixlore.dev>
In-Reply-To: <165776@nixpkgs.nixlore.dev>
References: <165776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165776/commits/c0a5e3ee41edeca7e3a79f6530308b0637cec5e4
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e317c16309c7fe6f30213e705f3cecdbd2275eb)
---
 pkgs/applications/misc/dbeaver/default.nix  | 1 +
 pkgs/development/java-modules/maven-fod.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index 1aa9d1af33d9..266f0f33aea9 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -31,6 +31,7 @@ javaPackages.mavenfod rec {
   };
 
   mvnSha256 = "7Sm1hAoi5xc4MLONOD8ySLLkpao0qmlMRRva/8zR210=";
+  mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
     copyDesktopItems
diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
index 3e0d460ee488..24ce572af574 100644
--- a/pkgs/development/java-modules/maven-fod.nix
+++ b/pkgs/development/java-modules/maven-fod.nix
@@ -10,6 +10,7 @@
 , mvnSha256 ? "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 , mvnHash ? "sha256-${mvnSha256}"
 , mvnFetchExtraArgs ? {}
+, mvnParameters ? ""
 , ...
 } @args:
 
@@ -26,7 +27,7 @@ stdenv.mkDerivation (rec {
     ];
 
     buildPhase = ''
-      mvn package -Dmaven.repo.local=$out/.m2 -P desktop,all-platforms
+      mvn package -Dmaven.repo.local=$out/.m2 ${mvnParameters}
     '';
 
     # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
