From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.sniffio: Use pytestCheckHook
Date: Sat, 10 Dec 2022 09:52:46 +0000
Message-ID: <205430.patch.19e6e26e8a43@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/19e6e26e8a43a830e123449f376d1604f163d262
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and set format. Reformat.
---
 .../python-modules/sniffio/default.nix        | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
index bc2cd66b0a33..0a8dc4aef4e5 100644
--- a/pkgs/development/python-modules/sniffio/default.nix
+++ b/pkgs/development/python-modules/sniffio/default.nix
@@ -1,25 +1,33 @@
-{ buildPythonPackage, lib, fetchPypi, glibcLocales, isPy3k
-, pythonOlder, pytest, curio
+{ buildPythonPackage
+, lib
+, fetchPypi
+, glibcLocales
+, isPy3k
+, pythonOlder
+, pytestCheckHook
+, curio
 }:
 
 buildPythonPackage rec {
   pname = "sniffio";
   version = "1.3.0";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-5gMFxeXTFPU4klm38iqqM9j33uSXYxGSNK83VcVbkQE=";
+    hash = "sha256-5gMFxeXTFPU4klm38iqqM9j33uSXYxGSNK83VcVbkQE=";
   };
 
   disabled = !isPy3k;
 
-  buildInputs = [ glibcLocales ];
+  buildInputs = [
+    glibcLocales
+  ];
 
-  checkInputs = [ pytest curio ];
-
-  checkPhase = ''
-    pytest
-  '';
+  checkInputs = [
+    curio
+    pytestCheckHook
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/python-trio/sniffio";
