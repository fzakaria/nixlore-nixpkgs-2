From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] feedback from PR review.
Date: Mon, 24 Oct 2022 13:41:54 +0000
Message-ID: <197551.patch.cd4b36500275@nixpkgs.nixlore.dev>
In-Reply-To: <197551@nixpkgs.nixlore.dev>
References: <197551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197551/commits/cd4b365002757df1819521adee8803b9c8818f31
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/testbook/default.nix       | 32 ++++++++++---------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
index 3ef95b2e8d54..615fb96cd142 100644
--- a/pkgs/development/python-modules/testbook/default.nix
+++ b/pkgs/development/python-modules/testbook/default.nix
@@ -1,15 +1,15 @@
-{
-  lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
-  nbformat,
-  nbclient,
-  ipykernel,
-  pandas,
-  pytest,
-  traitlets,
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, nbformat
+, nbclient
+, ipykernel
+, pandas
+, pytestCheckHook
+, traitlets
 }:
+
 buildPythonPackage rec {
   pname = "testbook";
   version = "0.4.2";
@@ -32,16 +32,18 @@ buildPythonPackage rec {
   checkInputs = [
     ipykernel
     pandas
-    pytest
+    pytestCheckHook
     traitlets
   ];
 
-  checkPhase = "pytest";
+  pythonImportsCheck = [
+    "testbook"
+  ];
 
   meta = with lib; {
     description = "A unit testing framework extension for testing code in Jupyter Notebooks";
     homepage = "https://testbook.readthedocs.io/";
-    license = with licenses; [bsd3];
-    maintainers = with maintainers; [djacu];
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ djacu ];
   };
 }
