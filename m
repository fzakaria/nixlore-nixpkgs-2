From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/36] python3Packages.pycares: 3.1.1 -> 4.0.0
Date: Wed, 02 Jun 2021 02:50:41 +0000
Message-ID: <125321.patch.9f73d45e2ed0@nixpkgs.nixlore.dev>
In-Reply-To: <125321@nixpkgs.nixlore.dev>
References: <125321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125321/commits/9f73d45e2ed02f32058f46de2cebc5b57c2617b5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycares/default.nix        | 29 ++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/pycares/default.nix b/pkgs/development/python-modules/pycares/default.nix
index 9b3ec94babcf..b01b82eb9673 100644
--- a/pkgs/development/python-modules/pycares/default.nix
+++ b/pkgs/development/python-modules/pycares/default.nix
@@ -1,35 +1,38 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, python
 , c-ares
 , cffi
+, fetchPypi
+, idna
 }:
 
 buildPythonPackage rec {
   pname = "pycares";
-  version = "3.1.1";
+  version = "4.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "18dfd4fd300f570d6c4536c1d987b7b7673b2a9d14346592c5d6ed716df0d104";
+    sha256 = "sha256-0BVPxXU7CIdY++ybwTfhsku4T8DGoJclyLrCWjQjEc0=";
   };
 
-  buildInputs = [ c-ares ];
-
-  propagatedBuildInputs = [ cffi ];
+  buildInputs = [
+    c-ares
+  ];
 
-  checkPhase = ''
-    ${python.interpreter} tests/tests.py
-  '';
+  propagatedBuildInputs = [
+    cffi
+    idna
+  ];
 
-  # requires network access
+  # Requires network access
   doCheck = false;
 
+  pythonImportsCheck = [ "pycares" ];
+
   meta = with lib; {
+    description = "Python interface for c-ares";
     homepage = "https://github.com/saghul/pycares";
-    description = "Interface for c-ares";
     license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
   };
-
 }
