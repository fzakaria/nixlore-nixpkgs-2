From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.tqdm: 4.64.1 -> 4.65.0
Date: Mon, 14 Aug 2023 20:54:54 +0000
Message-ID: <249201.patch.c0b1bc8f0beb@nixpkgs.nixlore.dev>
In-Reply-To: <249201@nixpkgs.nixlore.dev>
References: <249201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249201/commits/c0b1bc8f0bebe5aeb893b26570f27a097f725524
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tqdm/tqdm/releases/tag/v4.65.0
---
 .../python-modules/tqdm/default.nix           | 27 ++++++++++---------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
index 891771ebc698..30aba65f8f72 100644
--- a/pkgs/development/python-modules/tqdm/default.nix
+++ b/pkgs/development/python-modules/tqdm/default.nix
@@ -2,23 +2,27 @@
 , stdenv
 , buildPythonPackage
 , fetchPypi
-, setuptools-scm
-, pytestCheckHook
-, pytest-asyncio
-, pytest-timeout
 , numpy
 , pandas
+, pytest-asyncio
+, pytest-timeout
+, pytestCheckHook
+, pythonOlder
 , rich
+, setuptools-scm
 , tkinter
 }:
 
 buildPythonPackage rec {
   pname = "tqdm";
-  version = "4.64.1";
+  version = "4.65.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-X09oKgBJUcG0ULx1PHEOkoDFdGzm/+3uJT3by/VM8eQ=";
+    hash = "sha256-GHH7aKhrj7O1nKTN09zMvH5tYT7u0x9MMyUxl3uJvrU=";
   };
 
   nativeBuildInputs = [
@@ -37,11 +41,6 @@ buildPythonPackage rec {
     # pandas is not supported on i686 or risc-v
     lib.optional (!stdenv.isi686 && !stdenv.hostPlatform.isRiscV) pandas;
 
-  pytestFlagsArray = [
-    # pytest-asyncio 0.17.0 compat; https://github.com/tqdm/tqdm/issues/1289
-    "--asyncio-mode=strict"
-  ];
-
   # Remove performance testing.
   # Too sensitive for on Hydra.
   disabledTests = [
@@ -50,12 +49,14 @@ buildPythonPackage rec {
 
   LC_ALL="en_US.UTF-8";
 
-  pythonImportsCheck = [ "tqdm" ];
+  pythonImportsCheck = [
+    "tqdm"
+  ];
 
   meta = with lib; {
     description = "A Fast, Extensible Progress Meter";
     homepage = "https://github.com/tqdm/tqdm";
-    changelog = "https://tqdm.github.io/releases/";
+    changelog = "https://github.com/tqdm/tqdm/releases/tag/v${version}";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fridh ];
   };
