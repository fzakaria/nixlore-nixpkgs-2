From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] go: add smoke test to passthru
Date: Sun, 07 Aug 2022 21:57:24 +0000
Message-ID: <185604.patch.9fd8adba6fb7@nixpkgs.nixlore.dev>
In-Reply-To: <185604@nixpkgs.nixlore.dev>
References: <185604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185604/commits/9fd8adba6fb7b09e7166e3f626d0899794086438
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.18.nix | 10 +++++++++-
 pkgs/development/compilers/go/1.19.nix | 10 +++++++++-
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index d12bd3984d18..7b208da59882 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -11,11 +11,16 @@
 , buildPackages
 , pkgsBuildTarget
 , threadsCross
+, testers
+, skopeo
+, buildGo118Module
 }:
 
 let
   goBootstrap = buildPackages.callPackage ./bootstrap116.nix { };
 
+  skopeoTest = skopeo.override { buildGoModule = buildGo118Module; };
+
   goarch = platform: {
     "aarch64" = "arm64";
     "arm" = "arm";
@@ -160,7 +165,10 @@ stdenv.mkDerivation rec {
   disallowedReferences = [ goBootstrap ];
 
   passthru = {
-    inherit goBootstrap;
+    inherit goBootstrap skopeoTest;
+    tests = {
+      skopeo = testers.testVersion { package = skopeoTest; };
+    };
   };
 
   meta = with lib; {
diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index 4fc48b8dea18..0bc473b13d34 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -11,11 +11,16 @@
 , buildPackages
 , pkgsBuildTarget
 , threadsCross
+, testers
+, skopeo
+, buildGo119Module
 }:
 
 let
   goBootstrap = buildPackages.callPackage ./bootstrap116.nix { };
 
+  skopeoTest = skopeo.override { buildGoModule = buildGo119Module; };
+
   goarch = platform: {
     "aarch64" = "arm64";
     "arm" = "arm";
@@ -160,7 +165,10 @@ stdenv.mkDerivation rec {
   disallowedReferences = [ goBootstrap ];
 
   passthru = {
-    inherit goBootstrap;
+    inherit goBootstrap skopeoTest;
+    tests = {
+      skopeo = testers.testVersion { package = skopeoTest; };
+    };
   };
 
   meta = with lib; {
