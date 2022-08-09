From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.annoy: add pythonImportsCheck
Date: Tue, 09 Aug 2022 15:13:10 +0000
Message-ID: <185800.patch.a72636c7401d@nixpkgs.nixlore.dev>
In-Reply-To: <185800@nixpkgs.nixlore.dev>
References: <185800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185800/commits/a72636c7401dee0a92b7fc0c9bea4ab014759088
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/annoy/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/annoy/default.nix b/pkgs/development/python-modules/annoy/default.nix
index 650fd671843e..97841a6a62d8 100644
--- a/pkgs/development/python-modules/annoy/default.nix
+++ b/pkgs/development/python-modules/annoy/default.nix
@@ -3,23 +3,33 @@
 , fetchPypi
 , h5py
 , nose
+, pythonOlder
 }:
 
 buildPythonPackage rec {
-  version = "1.17.1";
   pname = "annoy";
+  version = "1.17.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-vxd9vq+4H2OyrB4SRrHyairMguc7pGY4c00p2CWBIto=";
+    hash = "sha256-vxd9vq+4H2OyrB4SRrHyairMguc7pGY4c00p2CWBIto=";
   };
 
-  nativeBuildInputs = [ h5py ];
+  nativeBuildInputs = [
+    h5py
+  ];
 
   checkInputs = [
     nose
   ];
 
+  pythonImportsCheck = [
+    "annoy"
+  ];
+
   meta = with lib; {
     description = "Approximate Nearest Neighbors in C++/Python optimized for memory usage and loading/saving to disk";
     homepage = "https://github.com/spotify/annoy";
