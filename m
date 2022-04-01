From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.libthumbor: disable on older Python releases
Date: Fri, 01 Apr 2022 11:50:55 +0000
Message-ID: <166806.patch.af09feefd543@nixpkgs.nixlore.dev>
In-Reply-To: <166806@nixpkgs.nixlore.dev>
References: <166806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166806/commits/af09feefd543087646128c196c3a805c614a7d99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add pythonImportsCheck
---
 .../python-modules/libthumbor/default.nix     | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/libthumbor/default.nix b/pkgs/development/python-modules/libthumbor/default.nix
index 1565b4da9e5b..2d953d863de1 100644
--- a/pkgs/development/python-modules/libthumbor/default.nix
+++ b/pkgs/development/python-modules/libthumbor/default.nix
@@ -9,21 +9,34 @@
 buildPythonPackage rec {
   pname = "libthumbor";
   version = "2.0.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-1PsiFZrTDVQqy8A3nkaM5LdPiBoriRgHkklTOiczN+g=";
+    hash = "sha256-1PsiFZrTDVQqy8A3nkaM5LdPiBoriRgHkklTOiczN+g=";
   };
 
-  buildInputs = [ django ];
-  propagatedBuildInputs = [ six pycrypto ];
+  buildInputs = [
+    django 
+  ];
+
+  propagatedBuildInputs = [
+    six
+    pycrypto
+  ];
 
   doCheck = false;
 
+  pythonImportsCheck = [
+    "libthumbor"
+  ];
+
   meta = with lib; {
-    description = "libthumbor is the python extension to thumbor";
+    description = "Python extension to thumbor";
     homepage = "https://github.com/heynemann/libthumbor";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
-
 }
