From: "Nicolas M" <penguwin@penguwin.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Improvements suggested by @SuperSandro2000
Date: Mon, 19 Oct 2020 22:51:23 +0000
Message-ID: <101102.patch.78ed7bc8383a@nixpkgs.nixlore.dev>
In-Reply-To: <101102@nixpkgs.nixlore.dev>
References: <101102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101102/commits/78ed7bc8383a337c42bf39756e31a04031759776
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usee python3Packages directly to avoid the overwrite in callPackage

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/science/misc/nextinspace/default.nix | 6 +++---
 pkgs/top-level/all-packages.nix                        | 4 +---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/misc/nextinspace/default.nix b/pkgs/applications/science/misc/nextinspace/default.nix
index 82998f9a6680..1b1b6bf12484 100644
--- a/pkgs/applications/science/misc/nextinspace/default.nix
+++ b/pkgs/applications/science/misc/nextinspace/default.nix
@@ -1,6 +1,6 @@
-{ lib, buildPythonPackage, fetchPypi, pythonPackages }:
+{ lib, fetchPypi, python3Packages }:
 
-buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "nextinspace";
   version = "1.0.2";
 
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "0wrvdwpxwf9aq4mq377mmdlhbgy2ngzf58frp71jdbsipkhb2kcf";
   };
 
-  pythonPath = with pythonPackages; [
+  pythonPath = with python3Packages; [
     requests
     tzlocal
     colorama
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f105471dd279..cfec85a891bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26778,9 +26778,7 @@ in
 
   netlogo = callPackage ../applications/science/misc/netlogo { };
 
-  nextinspace = python3Packages.callPackage ../applications/science/misc/nextinspace {
-    pythonPackages = python3Packages;
-  };
+  nextinspace = python3Packages.callPackage ../applications/science/misc/nextinspace { };
 
   ns-3 = callPackage ../development/libraries/science/networking/ns-3 { python = python3; };
 
