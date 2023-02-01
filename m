From: "Roman Gonzalez" <rgonzalez@digitalocean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] locate-dominating-file: fix Darwin build
Date: Wed, 01 Feb 2023 23:19:21 +0000
Message-ID: <214069.patch.a66af6ba3a3b@nixpkgs.nixlore.dev>
In-Reply-To: <214069@nixpkgs.nixlore.dev>
References: <214069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214069/commits/a66af6ba3a3bfe40ca746487fa343662f1907744
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/locate-dominating-file/default.nix   | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/locate-dominating-file/default.nix b/pkgs/tools/misc/locate-dominating-file/default.nix
index c4c55ca3b068..7e0d0664b563 100644
--- a/pkgs/tools/misc/locate-dominating-file/default.nix
+++ b/pkgs/tools/misc/locate-dominating-file/default.nix
@@ -2,13 +2,14 @@
 , bash
 , fetchFromGitHub
 , lib
-, stdenvNoCC
+, resholve
+, coreutils
 , getopt
 }:
 let
   version = "0.0.1";
 in
-stdenvNoCC.mkDerivation {
+resholve.mkDerivation {
   pname = "locate-dominating-file";
   inherit version;
   src = fetchFromGitHub {
@@ -24,12 +25,12 @@ stdenvNoCC.mkDerivation {
     done
   '';
 
-  buildInputs = [ getopt ];
-
-  doCheck = true;
+  buildInputs = [ getopt coreutils ];
 
   checkInputs = [ (bats.withLibraries (p: [ p.bats-support p.bats-assert ])) ];
 
+  doCheck = true;
+
   checkPhase = ''
     runHook preCheck
 
@@ -47,6 +48,15 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  solutions.default = {
+    scripts = [ "bin/locate-dominating-file" ];
+    interpreter = "${bash}/bin/bash";
+    inputs = [
+      coreutils
+      getopt
+    ];
+  };
+
   meta = with lib; {
     homepage = "https://github.com/roman/locate-dominating-file";
     description = "Program that looks up in a directory hierarchy for a given filename";
