From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3bro: remove use_2to3
Date: Mon, 23 May 2022 21:34:43 +0000
Message-ID: <174191.patch.ab405d879124@nixpkgs.nixlore.dev>
In-Reply-To: <174191@nixpkgs.nixlore.dev>
References: <174191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174191/commits/ab405d87912467304e5c213c81e2ba2c739611bb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa608e458c7f9eac3a9fdf7c546a7cf82fc4ffd3)
---
 pkgs/tools/admin/s3bro/default.nix | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/s3bro/default.nix b/pkgs/tools/admin/s3bro/default.nix
index 35cf7b11e645..ec9a657461a0 100644
--- a/pkgs/tools/admin/s3bro/default.nix
+++ b/pkgs/tools/admin/s3bro/default.nix
@@ -1,21 +1,38 @@
-{ lib, python3Packages }:
+{ lib
+, python3
+}:
 
-python3Packages.buildPythonPackage rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "s3bro";
   version = "2.8";
+  format = "setuptools";
 
-  src = python3Packages.fetchPypi {
+  src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "0k25g3vch0q772f29jlghda5mjvps55h5lgwhwwbd5g2nlnrrspq";
+    hash = "sha256-+OqcLbXilbY4h/zRAkvRd8taVIOPyiScOAcDyPZ4RUw=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ boto3 botocore click termcolor ];
+  propagatedBuildInputs = with python3.pkgs; [
+    boto3
+    botocore
+    click
+    termcolor
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "use_2to3=True," ""
+  '';
 
   # No tests
   doCheck = false;
 
+  pythonImportsCheck = [
+    "s3bro"
+  ];
+
   meta = with lib; {
-    description = "A handy s3 cli tool";
+    description = "s3 CLI tool";
     homepage = "https://github.com/rsavordelli/s3bro";
     license = licenses.mit;
     maintainers = with maintainers; [ psyanticy ];
