From: "Michael Mogenson" <michael.mogenson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teensy-loader-cli: 2.1+unstable -> 2.2 and support MacOS
Date: Wed, 02 Mar 2022 19:37:20 +0000
Message-ID: <162525.patch.31567b1808a1@nixpkgs.nixlore.dev>
In-Reply-To: <162525@nixpkgs.nixlore.dev>
References: <162525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162525/commits/31567b1808a1f83f448f4400eb357e5eeaa17604
X-GitHub-Login: mogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump version to latest stable release.
Add buildInputs and makeFlags to build for MacOS.
---
 .../embedded/teensy-loader-cli/default.nix     | 18 +++++++++++++-----
 pkgs/top-level/all-packages.nix                |  4 +++-
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/embedded/teensy-loader-cli/default.nix b/pkgs/development/embedded/teensy-loader-cli/default.nix
index ccae93770249..cdef72d492e7 100644
--- a/pkgs/development/embedded/teensy-loader-cli/default.nix
+++ b/pkgs/development/embedded/teensy-loader-cli/default.nix
@@ -4,16 +4,18 @@
 , go-md2man
 , installShellFiles
 , libusb-compat-0_1
+, IOKit
+, xcbuild
 }:
 
 stdenv.mkDerivation rec {
   pname = "teensy-loader-cli";
-  version = "2.1+unstable=2021-04-10";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "PaulStoffregen";
     repo = "teensy_loader_cli";
-    rev = "9dbbfa3b367b6c37e91e8a42dae3c6edfceccc4d";
+    rev = "refs/tags/${version}";
     sha256 = "lQ1XtaWPr6nvE8NArD1980QVOH6NggO3FlfsntUjY7s=";
   };
 
@@ -22,9 +24,15 @@ stdenv.mkDerivation rec {
     installShellFiles
   ];
 
-  buildInputs = [
-    libusb-compat-0_1
-  ];
+  buildInputs =
+    if stdenv.isDarwin then [
+      IOKit
+      xcbuild
+    ] else [
+      libusb-compat-0_1
+    ];
+
+  makeFlags = lib.optional stdenv.isDarwin [ "OS=MACOSX" ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7628217ef7e6..290e70974732 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15742,7 +15742,9 @@ with pkgs;
 
   teensyduino = arduino-core.override { withGui = true; withTeensyduino = true; };
 
-  teensy-loader-cli = callPackage ../development/embedded/teensy-loader-cli { };
+  teensy-loader-cli = callPackage ../development/embedded/teensy-loader-cli {
+    inherit (darwin.apple_sdk.frameworks) IOKit;
+  };
 
   tytools = libsForQt5.callPackage ../development/embedded/tytools { };
 
