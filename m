From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydicom: unbreak
Date: Tue, 29 Dec 2020 05:34:01 +0000
Message-ID: <107864.patch.8b031aab25b3@nixpkgs.nixlore.dev>
In-Reply-To: <107864@nixpkgs.nixlore.dev>
References: <107864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107864/commits/8b031aab25b3723087eec90b6879e74cbadb2abc
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydicom/default.nix        | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index 24186c09dcd5..565fadf4643c 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -1,14 +1,27 @@
-{ stdenv
+{ lib
 , buildPythonPackage
 , fetchPypi
+, fetchFromGitHub
 , isPy27
 , pytest
-, pytestrunner
 , pytestCheckHook
 , numpy
 , pillow
 }:
+let pydicom-data = buildPythonPackage rec {
+  version = "2020.07.27";
+  pname = "pydicom-data";
 
+  src = fetchFromGitHub {
+    owner = "pydicom";
+    repo = pname;
+    rev = "bbb723879690bb77e077a6d57657930998e92bd5";
+    sha256 = "0fdb3rqjd1s2hjylf1vrlzhhkxnb9837s5cnb2idb95gx6ska8kl";
+  };
+
+  buildInputs = [ pytest ];
+};
+in
 buildPythonPackage rec {
   version = "2.1.1";
   pname = "pydicom";
@@ -21,11 +34,12 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy pillow ];
 
-  checkInputs = [ pytest pytestrunner pytestCheckHook ];
-  disabledTests = [ "test_invalid_bit_depth_raises" ];
-  # harmless failure; see https://github.com/pydicom/pydicom/issues/1119
+  checkInputs = [ pytestCheckHook pydicom-data ];
+  # This test assumes that the directory for pydicom-data is writable, and
+  # writes to $HOME
+  disabledTests = [ "test_data_manager" ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://pydicom.github.io";
     description = "Pure-Python package for working with DICOM files";
     license = licenses.mit;
