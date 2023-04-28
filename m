From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.blobfile: 2.0.1 -> 2.0.2
Date: Fri, 28 Apr 2023 08:39:15 +0000
Message-ID: <228679.patch.f1ab3a7dfdba@nixpkgs.nixlore.dev>
In-Reply-To: <228679@nixpkgs.nixlore.dev>
References: <228679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228679/commits/f1ab3a7dfdba5146b8f3d767dbf2aeb3233b5e7e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/christopher-hesse/blobfile/blob/v2.0.2/CHANGES.md
---
 .../python-modules/blobfile/default.nix       | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
index eb2462f33e9e..c4b6b3658114 100644
--- a/pkgs/development/python-modules/blobfile/default.nix
+++ b/pkgs/development/python-modules/blobfile/default.nix
@@ -1,25 +1,45 @@
-{ lib, buildPythonPackage, fetchPypi, pycryptodomex, filelock, urllib3, lxml }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, filelock
+, lxml
+, pycryptodomex
+, pythonOlder
+, urllib3
+}:
 
 buildPythonPackage rec {
   pname = "blobfile";
-  version = "2.0.1";
-  format = "wheel";
+  version = "2.0.2";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    format = "wheel";
-    python = "py3";
-    dist = "py3";
-    hash = "sha256-b1Gz6UjzCpLnNKl0sk/ND2pRhB/Qg96WiJkjFIE1jaI=";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "christopher-hesse";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vVoiNIN/LNdbedaOQ+gtj4jhzmrGri49fftHKG+K/fg=";
   };
 
-  propagatedBuildInputs = [ pycryptodomex filelock urllib3 lxml ];
+  propagatedBuildInputs = [
+    pycryptodomex
+    filelock
+    urllib3
+    lxml
+  ];
 
+  # Tests require a running Docker instance
   doCheck = false;
 
+  pythonImportsCheck = [
+    "blobfile"
+  ];
+
   meta = with lib; {
+    description = "Read Google Cloud Storage, Azure Blobs, and local paths with the same interface";
     homepage = "https://github.com/christopher-hesse/blobfile";
-    description = "Read Google Cloud Storage, Azure Blobs, and local paths with the same interface ";
+    changelog = "https://github.com/christopher-hesse/blobfile/blob/v${version}/CHANGES.md";
     license = licenses.mit;
     maintainers = with maintainers; [ happysalada ];
   };
