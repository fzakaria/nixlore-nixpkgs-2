From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] treewide: remove mavenfod overrides
Date: Tue, 20 Jun 2023 14:24:32 +0000
Message-ID: <238764.patch.40001fa439d8@nixpkgs.nixlore.dev>
In-Reply-To: <238764@nixpkgs.nixlore.dev>
References: <238764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238764/commits/40001fa439d86c0ef3a7d31d213620242047843f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dbeaver/default.nix             | 5 +----
 pkgs/applications/science/misc/gephi/default.nix       | 4 +---
 pkgs/development/tools/global-platform-pro/default.nix | 6 ++----
 3 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
index b984047bb7ad..488b64185b6e 100644
--- a/pkgs/applications/misc/dbeaver/default.nix
+++ b/pkgs/applications/misc/dbeaver/default.nix
@@ -16,7 +16,6 @@
 , maven
 , webkitgtk_4_1
 , glib-networking
-, javaPackages
 }:
 
 let
@@ -24,9 +23,7 @@ let
     jdk = jdk17;
   };
 in
-(javaPackages.mavenfod.override {
-  maven = mavenJdk17;
-}) rec {
+mavenJdk17.buildMavenPackage rec {
   pname = "dbeaver";
   version = "22.2.2"; # When updating also update mvnHash
 
diff --git a/pkgs/applications/science/misc/gephi/default.nix b/pkgs/applications/science/misc/gephi/default.nix
index fffc330b3d5b..3013f08c6982 100644
--- a/pkgs/applications/science/misc/gephi/default.nix
+++ b/pkgs/applications/science/misc/gephi/default.nix
@@ -5,9 +5,7 @@ let
     jdk = jdk11;
   };
 in
-(javaPackages.mavenfod.override {
-  maven = mavenJdk11;
-}) rec {
+mavenJdk11.buildMavenPackage rec {
   pname = "gephi";
   version = "0.10.1";
 
diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
index 229d47a8ec73..5a0bc0006953 100644
--- a/pkgs/development/tools/global-platform-pro/default.nix
+++ b/pkgs/development/tools/global-platform-pro/default.nix
@@ -1,13 +1,11 @@
-{ lib, javaPackages, fetchFromGitHub, jdk8, maven, makeWrapper, jre8_headless, pcsclite }:
+{ lib, fetchFromGitHub, jdk8, maven, makeWrapper, jre8_headless, pcsclite }:
 
 let
   mavenJdk8 = maven.override {
     jdk = jdk8;
   };
 in
-(javaPackages.mavenfod.override {
-  maven = mavenJdk8;
-}) rec {
+mavenJdk8.buildMavenPackage rec {
   pname = "global-platform-pro";
   version = "18.09.14";
   GPPRO_VERSION = "18.09.14-0-gb439b52"; # git describe --tags --always --long --dirty
