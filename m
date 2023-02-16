From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jdk11_webkit: init
Date: Thu, 16 Feb 2023 08:08:07 +0000
Message-ID: <216611.patch.9b5328caf3fc@nixpkgs.nixlore.dev>
In-Reply-To: <216611@nixpkgs.nixlore.dev>
References: <216611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216611/commits/9b5328caf3fc2f549a3546478909ac812bb6592a
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/openjfx/11.nix | 8 +++++---
 pkgs/top-level/all-packages.nix                   | 2 ++
 pkgs/top-level/java-packages.nix                  | 7 +++++++
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
index 164677c3b8dc..d3eba3a036cd 100644
--- a/pkgs/development/compilers/openjdk/openjfx/11.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/11.nix
@@ -1,6 +1,8 @@
 { stdenv, lib, fetchFromGitHub, writeText, gradle_7, pkg-config, perl, cmake
 , gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsa-lib, ffmpeg_4-headless, python3, ruby, icu68
-, openjdk11-bootstrap }:
+, openjdk11-bootstrap
+, withMedia ? true
+, withWebKit ? false }:
 
 let
   major = "11";
@@ -81,8 +83,8 @@ in makePackage {
   pname = "openjfx-modular-sdk";
 
   gradleProperties = ''
-    COMPILE_MEDIA = true
-    COMPILE_WEBKIT = false
+    COMPILE_MEDIA = ${if withMedia then "true" else "false"}
+    COMPILE_WEBKIT = ${if withWebKit then "true" else "false"}
   '';
 
   preBuild = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee84cd2bbd1..bf6c3a089aff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14973,8 +14973,10 @@ with pkgs;
   openjdk11-bootstrap = javaPackages.compiler.openjdk11-bootstrap;
   openjdk11 = javaPackages.compiler.openjdk11;
   openjdk11_headless = javaPackages.compiler.openjdk11.headless;
+  openjdk11_webkit = javaPackages.compiler.openjdk11_webkit;
   jdk11 = openjdk11;
   jdk11_headless = openjdk11_headless;
+  jdk11_webkit = openjdk11_webkit;
 
   openjdk17-bootstrap = javaPackages.compiler.openjdk17-bootstrap;
   openjdk17 = javaPackages.compiler.openjdk17;
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 769549847309..d208b47283c3 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -7,6 +7,7 @@ let
   fetchMaven = callPackage ../development/java-modules/m2install.nix { };
 
   openjfx11 = callPackage ../development/compilers/openjdk/openjfx/11.nix { };
+  openjfx11_webkit = callPackage ../development/compilers/openjdk/openjfx/11.nix { enableWebkit = true; };
   openjfx15 = callPackage ../development/compilers/openjdk/openjfx/15.nix { };
   openjfx17 = callPackage ../development/compilers/openjdk/openjfx/17.nix { };
   openjfx19 = callPackage ../development/compilers/openjdk/openjfx/19.nix { };
@@ -15,6 +16,7 @@ let
 
 in {
   inherit mavenbuild mavenfod fetchMaven openjfx11 openjfx15 openjfx17 openjfx19;
+  inherit openjfx11_webkit;
 
   compiler = let
 
@@ -154,6 +156,11 @@ in {
       ../development/compilers/openjdk/darwin/11.nix
       { openjfx = openjfx11; };
 
+    openjdk11_webkit = mkOpenjdk
+      ../development/compilers/openjdk/11.nix
+      ../development/compilers/openjdk/darwin/11.nix
+      { openjfx = openjfx11_webkit; };
+
     openjdk12 = mkOpenjdkLinuxOnly ../development/compilers/openjdk/12.nix {
         /* build segfaults with gcc9 or newer, so use gcc8 like Debian does */
         stdenv = gcc8Stdenv;
