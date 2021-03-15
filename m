From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] add missing libs to bepasty
Date: Mon, 15 Mar 2021 15:12:23 +0000
Message-ID: <116429.patch.d31535f07344@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/d31535f07344d24b1b7a13bead38f30001ef4489
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bepasty/default.nix | 37 ++++++++++++++---------------
 1 file changed, 18 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
index b02bc6b15100..343971e1534e 100644
--- a/pkgs/tools/misc/bepasty/default.nix
+++ b/pkgs/tools/misc/bepasty/default.nix
@@ -1,25 +1,25 @@
-{ python3
-, lib
-}:
+{ python3, lib }:
 
 let
   python = python3.override {
     self = python;
-    packageOverrides = self: super : {
-      xstatic-bootstrap = super.xstatic-bootstrap.overridePythonAttrs(oldAttrs: rec {
-        version = "3.3.7.1";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "0cgihyjb9rg6r2ddpzbjm31y0901vyc8m9h3v0zrhxydx1w9x50c";
-        };
-      });
+    packageOverrides = self: super: {
+      xstatic-bootstrap = super.xstatic-bootstrap.overridePythonAttrs
+        (oldAttrs: rec {
+          version = "3.3.7.1";
+          src = oldAttrs.src.override {
+            inherit version;
+            sha256 = "0cgihyjb9rg6r2ddpzbjm31y0901vyc8m9h3v0zrhxydx1w9x50c";
+          };
+        });
     };
   };
 
-#We need to use buildPythonPackage here to get the PYTHONPATH build correctly.
-#This is needed for services.bepasty
-#https://github.com/NixOS/nixpkgs/pull/38300
-in with python.pkgs; buildPythonPackage rec {
+  #We need to use buildPythonPackage here to get the PYTHONPATH build correctly.
+  #This is needed for services.bepasty
+  #https://github.com/NixOS/nixpkgs/pull/38300
+in with python.pkgs;
+buildPythonPackage rec {
   pname = "bepasty";
   version = "1.0.0";
 
@@ -28,8 +28,10 @@ in with python.pkgs; buildPythonPackage rec {
     pygments
     setuptools
     xstatic
+    xstatic-asciinema-player
     xstatic-bootbox
     xstatic-bootstrap
+    xstatic-font-awesome
     xstatic-jquery
     xstatic-jquery-file-upload
     xstatic-jquery-ui
@@ -43,10 +45,7 @@ in with python.pkgs; buildPythonPackage rec {
     sha256 = "sha256-rgb/xFYvZ44JUGw+RYfJVfg6stE/y/YjY6XSwO32Qkc=";
   };
 
-  checkInputs = [
-    pytest
-    selenium
-  ];
+  checkInputs = [ pytest selenium ];
 
   # No tests in sdist
   doCheck = false;
