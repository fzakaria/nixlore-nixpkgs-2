From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fix testbook package tests dependencies
Date: Mon, 24 Oct 2022 13:41:49 +0000
Message-ID: <197551.patch.50a2b6ed0c6a@nixpkgs.nixlore.dev>
In-Reply-To: <197551@nixpkgs.nixlore.dev>
References: <197551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197551/commits/50a2b6ed0c6ad6c4db0dce58b2114d759efe6790
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/testbook/default.nix         | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
index fed4e68327d8..5388d42d4a1d 100644
--- a/pkgs/development/python-modules/testbook/default.nix
+++ b/pkgs/development/python-modules/testbook/default.nix
@@ -1,10 +1,14 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   pythonOlder,
+  fetchFromGitHub,
   nbformat,
   nbclient,
+  ipykernel,
+  pandas,
+  pytest,
+  traitlets,
 }:
 buildPythonPackage rec {
   pname = "testbook";
@@ -21,10 +25,19 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    nbformat
     nbclient
+    nbformat
   ];
 
+  checkInputs = [
+    ipykernel
+    pandas
+    pytest
+    traitlets
+  ];
+
+  checkPhase = "pytest";
+
   meta = with lib; {
     description = "testbook is a unit testing framework extension for testing code in Jupyter Notebooks.";
     homepage = "https://testbook.readthedocs.io/";
