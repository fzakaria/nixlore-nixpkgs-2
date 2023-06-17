From: "Tillerino" <tillmann.gaida@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver: use JDK17 for Maven build
Date: Sat, 17 Jun 2023 08:18:22 +0000
Message-ID: <238211.patch.40be2f873490@nixpkgs.nixlore.dev>
In-Reply-To: <238211@nixpkgs.nixlore.dev>
References: <238211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238211/commits/40be2f873490e3f85deb99c6656592c39852db72
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JDK17 was already used to run DBeaver, but the Maven build started
failing recently when the JDK used implicitly by Maven was upgraded.
---
 pkgs/applications/misc/dbeaver/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index 07d0534f0734..82d8a0f54216 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -19,8 +19,12 @@
 , javaPackages
 }:
 
-(javaPackages.mavenfod.override {
-  inherit maven; # use overridden maven version (see dbeaver's entry in all-packages.nix)
+let mavenJdk17 = maven.override {
+  jdk = jdk17;
+};
+
+in (javaPackages.mavenfod.override {
+  maven = mavenJdk17; # use overridden maven version (see dbeaver's entry in all-packages.nix)
 }) rec {
   pname = "dbeaver";
   version = "22.2.2"; # When updating also update mvnSha256
@@ -32,13 +36,13 @@
     sha256 = "sha256-TUdtrhQ1JzqZx+QNauNA1P/+WDSSeOGIgGX3SdS0JTI=";
   };
 
-  mvnSha256 = "uu7UNRIuAx2GOh4+YxxoGRcV5QO8C72q32e0ynJdgFo=";
+  mvnSha256 = "87pf7XRXCuZlAbL54pX+a5Lo/874DmUr/W37/V+5YpQ=";
   mvnParameters = "-P desktop,all-platforms";
 
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
-    maven
+    mavenJdk17
   ];
 
   buildInputs = [
