From: "Daniel Rampelt" <drampelt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (darwin) openjdk: 16.0.1 -> 17.0.1
Date: Fri, 26 Nov 2021 00:05:40 +0000
Message-ID: <147438.patch.e5d88e74c1a2@nixpkgs.nixlore.dev>
In-Reply-To: <147438@nixpkgs.nixlore.dev>
References: <147438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147438/commits/e5d88e74c1a2b99e8321e9964f11e22f62dced58
X-GitHub-Login: drampelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing jdk17_headless on darwin will now install the expected
version in line with other platforms, see #145522
---
 .../compilers/openjdk/darwin/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/darwin/default.nix b/pkgs/development/compilers/openjdk/darwin/default.nix
index 1d6776303bf0..f4bebd7b36c0 100644
--- a/pkgs/development/compilers/openjdk/darwin/default.nix
+++ b/pkgs/development/compilers/openjdk/darwin/default.nix
@@ -1,20 +1,20 @@
 { lib, stdenv, fetchurl, unzip, setJavaClassPath }:
 let
-  # Details from https://www.azul.com/downloads/?version=java-16-sts&os=macos&package=jdk
+  # Details from https://www.azul.com/downloads/?version=java-17-lts&os=macos&package=jdk
   # Note that the latest build may differ by platform
   dist = {
     x86_64-darwin = {
       arch = "x64";
-      zuluVersion = "16.30.15";
-      jdkVersion = "16.0.1";
-      sha256 = "1jihn125dmxr9y5h9jq89zywm3z6rbwv5q7msfzsf2wzrr13jh0z";
+      zuluVersion = "17.30.15";
+      jdkVersion = "17.0.1";
+      sha256 = "1sqhmmn8mzzj5cg0waw2fq0p1dzv0a2bq49888a46frpfvjlzmh9";
     };
 
     aarch64-darwin = {
       arch = "aarch64";
-      zuluVersion = "16.30.19";
-      jdkVersion = "16.0.1";
-      sha256 = "1i0bcjx3acb5dhslf6cabdcnd6mrz9728vxw9hb4al5y3f5fll4w";
+      zuluVersion = "17.30.15";
+      jdkVersion = "17.0.1";
+      sha256 = "04wrz9fcq69wkvc5nbaa24qibd6g8h4vrgpaxcizpzffx5f4446f";
     };
   }."${stdenv.hostPlatform.system}";
 
