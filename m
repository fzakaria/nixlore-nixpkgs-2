From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spdlog: 1.8.5 -> 1.9.2
Date: Wed, 18 Aug 2021 06:31:33 +0000
Message-ID: <134609.patch.7321b0cb1f99@nixpkgs.nixlore.dev>
In-Reply-To: <134609@nixpkgs.nixlore.dev>
References: <134609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134609/commits/7321b0cb1f998d2c92ad1b2fd81f918237a55210
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spdlog/default.nix | 10 +++---
 pkgs/top-level/all-packages.nix               | 33 +++++++++++++++----
 2 files changed, 32 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
index 0c75bdb9dd84..fdc65ca29032 100644
--- a/pkgs/development/libraries/spdlog/default.nix
+++ b/pkgs/development/libraries/spdlog/default.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fmt }:
+{ lib, stdenv, fetchFromGitHub, cmake, fmt_7, fmt_8 }:
 
 let
-  generic = { version, sha256 }:
+  generic = { version, sha256, fmt }:
     stdenv.mkDerivation {
       pname = "spdlog";
       inherit version;
@@ -49,12 +49,14 @@ let
 in
 {
   spdlog_1 = generic {
-    version = "1.8.5";
-    sha256 = "sha256-D29jvDZQhPscaOHlrzGN1s7/mXlcsovjbqYpXd7OM50=";
+    version = "1.9.2";
+    sha256 = "sha256-GSUdHtvV/97RyDKy8i+ticnSlQCubGGWHg4Oo+YAr8Y=";
+    fmt = fmt_8;
   };
 
   spdlog_0 = generic {
     version = "0.17.0";
     sha256 = "112kfh4fbpm5cvrmgbgz4d8s802db91mhyjpg7cwhlywffnzkwr9";
+    fmt = fmt_7;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index adafebaa1215..f2cc2ce683ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2332,7 +2332,9 @@ with pkgs;
 
   czkawka = callPackage ../tools/misc/czkawka { };
 
-  cherrytree = callPackage ../applications/misc/cherrytree { };
+  cherrytree = callPackage ../applications/misc/cherrytree {
+    fmt = fmt_8;
+  };
 
   chntpw = callPackage ../tools/security/chntpw { };
 
@@ -4540,6 +4542,7 @@ with pkgs;
 
   vowpal-wabbit = callPackage ../applications/science/machine-learning/vowpal-wabbit {
     boost = boost17x;
+    fmt = fmt_8;
   };
 
   utahfs = callPackage ../applications/networking/utahfs { };
@@ -5810,7 +5813,9 @@ with pkgs;
 
   haste-client = callPackage ../tools/misc/haste-client { };
 
-  hal-hardware-analyzer = libsForQt5.callPackage ../applications/science/electronics/hal-hardware-analyzer { };
+  hal-hardware-analyzer = libsForQt5.callPackage ../applications/science/electronics/hal-hardware-analyzer {
+    fmt = fmt_8;
+  };
 
   half = callPackage ../development/libraries/half { };
 
@@ -11800,7 +11805,9 @@ with pkgs;
 
   liquibase = callPackage ../development/tools/database/liquibase { };
 
-  lizardfs = callPackage ../tools/filesystems/lizardfs { };
+  lizardfs = callPackage ../tools/filesystems/lizardfs {
+    fmt = fmt_8;
+  };
 
   lobster = callPackage ../development/compilers/lobster {
     inherit (darwin) cf-private;
@@ -13292,7 +13299,9 @@ with pkgs;
 
   buildBazelPackage = callPackage ../build-support/build-bazel-package { };
 
-  bear = callPackage ../development/tools/build-managers/bear { };
+  bear = callPackage ../development/tools/build-managers/bear {
+    fmt = fmt_8;
+  };
 
   bin_replace_string = callPackage ../development/tools/misc/bin_replace_string { };
 
@@ -15272,6 +15281,7 @@ with pkgs;
 
   far2l = callPackage ../applications/misc/far2l {
     stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
+    fmt = fmt_8;
   };
 
   farbfeld = callPackage ../development/libraries/farbfeld { };
@@ -19800,7 +19810,9 @@ with pkgs;
 
   grafana-image-renderer = callPackage ../servers/monitoring/grafana-image-renderer { };
 
-  gerbera = callPackage ../servers/gerbera {};
+  gerbera = callPackage ../servers/gerbera {
+    fmt = fmt_8;
+  };
 
   gobetween = callPackage ../servers/gobetween { };
 
@@ -25124,7 +25136,9 @@ with pkgs;
 
   rootbar = callPackage ../applications/misc/rootbar {};
 
-  waybar = callPackage ../applications/misc/waybar {};
+  waybar = callPackage ../applications/misc/waybar {
+    fmt = fmt_8;
+  };
 
   wbg = callPackage ../applications/misc/wbg { };
 
@@ -26483,7 +26497,9 @@ with pkgs;
 
   ngt = callPackage ../development/libraries/ngt { };
 
-  nheko = libsForQt5.callPackage ../applications/networking/instant-messengers/nheko { };
+  nheko = libsForQt5.callPackage ../applications/networking/instant-messengers/nheko {
+    fmt = fmt_8;
+  };
 
   nomacs = libsForQt5.callPackage ../applications/graphics/nomacs { };
 
@@ -28474,15 +28490,18 @@ with pkgs;
 
   kodi = callPackage ../applications/video/kodi {
     jre_headless = jdk11_headless;
+    fmt = fmt_8;
   };
 
   kodi-wayland = callPackage ../applications/video/kodi {
     jre_headless = jdk11_headless;
+    fmt = fmt_8;
     waylandSupport = true;
   };
 
   kodi-gbm = callPackage ../applications/video/kodi {
     jre_headless = jdk11_headless;
+    fmt = fmt_8;
     gbmSupport = true;
   };
 
