From: =?utf-8?q?Sebastian_Reu=C3=9Fe?= <seb@schattenkopie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ballerina: add smoke test
Date: Wed, 13 Jul 2022 05:47:06 +0000
Message-ID: <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
In-Reply-To: <181319@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319/commits/cd3591f562d507782697887b03abace44e383a0f
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ballerina/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
index 6de0bebb7863..1776d5a23c7b 100644
--- a/pkgs/development/compilers/ballerina/default.nix
+++ b/pkgs/development/compilers/ballerina/default.nix
@@ -1,4 +1,4 @@
-{ lib, makeWrapper, fetchzip, stdenv, openjdk }:
+{ ballerina, lib, writeText, runCommand, makeWrapper, fetchzip, stdenv, openjdk }:
 let
   version = "2201.1.0";
   codeName = "swan-lake";
@@ -22,6 +22,19 @@ in stdenv.mkDerivation {
     wrapProgram $out/bin/bal --set JAVA_HOME ${openjdk}/lib/openjdk
   '';
 
+  passthru.tests.smokeTest = let
+    helloWorld = writeText "hello-world.bal" ''
+      import ballerina/io;
+      public function main() {
+        io:println("Hello, World!");
+      }
+    '';
+  in runCommand "ballerina-${version}-smoketest" { } ''
+    ${ballerina}/bin/bal run ${helloWorld} >$out
+    read result <$out
+    [[ $result = "Hello, World!" ]]
+  '';
+
   meta = with lib; {
     description = "An open-source programming language for the cloud";
     license = licenses.asl20;
