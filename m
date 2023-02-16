From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wip
Date: Thu, 16 Feb 2023 08:08:09 +0000
Message-ID: <216611.patch.cec09174ca77@nixpkgs.nixlore.dev>
In-Reply-To: <216611@nixpkgs.nixlore.dev>
References: <216611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216611/commits/cec09174ca77d27ad6f39da5c4b2af719ec0bedc
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/openjdk/openjfx/11.nix          | 38 ++++++++++++++++---
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
index 477761a16652..3fc960b836eb 100644
--- a/pkgs/development/compilers/openjdk/openjfx/11.nix
+++ b/pkgs/development/compilers/openjdk/openjfx/11.nix
@@ -1,8 +1,29 @@
-{ stdenv, lib, fetchFromGitHub, writeText, gradle_7, pkg-config, perl, cmake
-, gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsa-lib, ffmpeg_4-headless, python3, ruby, icu71
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchurl
+, writeText
+, gradle_7
+, pkg-config
+, perl
+, cmake
+, gperf
+, gtk2
+, gtk3
+, libXtst
+, libXxf86vm
+, glib
+, alsa-lib
+, ffmpeg_4-headless
+, python3
+, ruby
+, icu71
 , openjdk11-bootstrap
+, strace
+, lurk
 , withMedia ? true
-, withWebKit ? false }:
+, withWebKit ? false
+}:
 
 let
   major = "11";
@@ -13,6 +34,11 @@ let
     java = openjdk11-bootstrap;
   });
 
+  icuBinLZip = fetchurl {
+    sha256 = "sha256-46DjI123Hkmp5vnhYnLu78CG72bIBRM4A6mgk2OLOko=";
+    url = "https://github.com/unicode-org/icu/releases/download/release-71-1/icu4c-71_1-data-bin-l.zip";
+  };
+
   NIX_CFLAGS_COMPILE = [
     # avoids errors about deprecation of GTypeDebugFlags, GTimeVal, etc.
     "-DGLIB_DISABLE_DEPRECATION_WARNINGS"
@@ -54,7 +80,8 @@ let
       export GRADLE_USER_HOME=$(mktemp -d)
       ln -s $config gradle.properties
       export NIX_CFLAGS_COMPILE="$(pkg-config --cflags glib-2.0) $NIX_CFLAGS_COMPILE"
-      gradle --no-daemon $gradleFlags sdk
+      #${lurk}/bin/lurk -f -o lurk.json gradle --no-daemon $gradleFlags sdk
+      ${strace}/bin/strace -f -o strace.txt gradle --no-daemon $gradleFlags sdk
 
       runHook postBuild
     '';
@@ -79,7 +106,8 @@ let
     outputHash = "sha256-syceJMUEknBDCHK8eGs6rUU3IQn+HnQfURfCrDxYPa9=";
   };
 
-in makePackage {
+in
+makePackage {
   pname = "openjfx-modular-sdk";
 
   gradleProperties = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf6c3a089aff..ecc3c6828a17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14959,7 +14959,7 @@ with pkgs;
 
   hugs = callPackage ../development/interpreters/hugs { };
 
-  inherit (javaPackages) openjfx11 openjfx15 openjfx17;
+  inherit (javaPackages) openjfx11 openjfx11_webkit openjfx15 openjfx17;
   openjfx = openjfx17;
 
   openjdk8-bootstrap = javaPackages.compiler.openjdk8-bootstrap;
