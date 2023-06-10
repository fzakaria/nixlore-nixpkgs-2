From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pynvim: remove pytest-runner
Date: Sat, 10 Jun 2023 17:01:02 +0000
Message-ID: <237077.patch.7096df961f91@nixpkgs.nixlore.dev>
In-Reply-To: <237077@nixpkgs.nixlore.dev>
References: <237077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237077/commits/7096df961f91fbd739e45f7cd84024c68106391b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
- add pythonImportsCheck
- add format
- add changelog to meta
---
 .../python-modules/pynvim/default.nix         | 37 ++++++++++++-------
 1 file changed, 23 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pynvim/default.nix b/pkgs/development/python-modules/pynvim/default.nix
index a59c1a34b629..8bed5bf24d21 100644
--- a/pkgs/development/python-modules/pynvim/default.nix
+++ b/pkgs/development/python-modules/pynvim/default.nix
@@ -1,38 +1,47 @@
-{ buildPythonPackage
+{ lib
+, buildPythonPackage
 , fetchPypi
-, lib
 , msgpack
 , greenlet
 , pythonOlder
 , isPyPy
-, pytest-runner
 }:
 
 buildPythonPackage rec {
   pname = "pynvim";
   version = "0.4.3";
-  disabled = pythonOlder "3.4";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-OnlTeL3l6AkvvrOhqZvpxhPSaFVC8dsOXG/UZ+7Vbf8=";
   };
 
-  nativeBuildInputs = [
-    pytest-runner
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace " + pytest_runner" ""
+  '';
+
+  propagatedBuildInputs = [
+    msgpack
+  ] ++ lib.optional (!isPyPy) [
+    greenlet
   ];
 
-  # Tests require pkgs.neovim,
-  # which we cannot add because of circular dependency.
+  # Tests require pkgs.neovim which we cannot add because of circular dependency
   doCheck = false;
 
-  propagatedBuildInputs = [ msgpack ]
-    ++ lib.optional (!isPyPy) greenlet;
+  pythonImportsCheck = [
+    "pynvim"
+  ];
 
-  meta = {
+  meta = with lib; {
     description = "Python client for Neovim";
-    homepage = "https://github.com/neovim/python-client";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ];
+    homepage = "https://github.com/neovim/pynvim";
+    changelog = "https://github.com/neovim/pynvim/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
   };
 }
