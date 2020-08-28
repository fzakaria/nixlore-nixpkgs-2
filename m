From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tldextract: fix build
Date: Fri, 28 Aug 2020 14:43:19 +0000
Message-ID: <96547.patch.7ebce6f53802@nixpkgs.nixlore.dev>
In-Reply-To: <96547@nixpkgs.nixlore.dev>
References: <96547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96547/commits/7ebce6f5380245238769e6cd1419fca4a3b301d8
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tldextract/default.nix     | 31 ++++++++++++++++---
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tldextract/default.nix b/pkgs/development/python-modules/tldextract/default.nix
index 8be197e5ca58..8e05e69fcfda 100644
--- a/pkgs/development/python-modules/tldextract/default.nix
+++ b/pkgs/development/python-modules/tldextract/default.nix
@@ -1,10 +1,18 @@
-{ lib, fetchPypi, buildPythonPackage
-, requests, requests-file, idna, pytest
+{ lib
+, fetchPypi
+, buildPythonPackage
+, setuptools_scm
+, requests
+, requests-file
+, idna
+, pytest-mock
+, pytest-pylint
+, pytestCheckHook
 , responses
 }:
 
 buildPythonPackage rec {
-  pname   = "tldextract";
+  pname = "tldextract";
   version = "2.2.3";
 
   src = fetchPypi {
@@ -12,8 +20,21 @@ buildPythonPackage rec {
     sha256 = "ab0e38977a129c72729476d5f8c85a8e1f8e49e9202e1db8dca76e95da7be9a8";
   };
 
-  propagatedBuildInputs = [ requests requests-file idna ];
-  checkInputs = [ pytest responses ];
+  nativeBuildInputs = [ setuptools_scm ];
+
+  propagatedBuildInputs = [ idna requests requests-file ];
+
+  checkInputs = [ pytestCheckHook pytest-pylint pytest-mock responses ];
+
+  # Disable test that require network access.
+  disabledTests = [
+    "test_log_snapshot_diff"
+  ];
+
+  # Avoid ImportMismatchError.
+  preCheck = ''
+    cd tests
+  '';
 
   meta = {
     homepage = "https://github.com/john-kurkowski/tldextract";
