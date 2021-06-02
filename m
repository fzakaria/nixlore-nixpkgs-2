From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/36] python3Packages.aiodns: 2.0.0 -> 3.0.0
Date: Wed, 02 Jun 2021 02:50:45 +0000
Message-ID: <125321.patch.f8beeb6f5965@nixpkgs.nixlore.dev>
In-Reply-To: <125321@nixpkgs.nixlore.dev>
References: <125321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125321/commits/f8beeb6f596593ce9d64a4d41e4edda794b5ed6f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiodns/default.nix         | 38 +++++++++++--------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/aiodns/default.nix b/pkgs/development/python-modules/aiodns/default.nix
index b2d725e8378c..9c626618ff0a 100644
--- a/pkgs/development/python-modules/aiodns/default.nix
+++ b/pkgs/development/python-modules/aiodns/default.nix
@@ -1,30 +1,38 @@
-{ lib, buildPythonPackage, fetchPypi, pythonOlder
-, python, pycares, typing ? null
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pycares
+, pythonOlder
+, typing
 }:
 
 buildPythonPackage rec {
   pname = "aiodns";
-  version = "2.0.0";
-  disabled = pythonOlder "3.5";
+  version = "3.0.0";
+  disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "815fdef4607474295d68da46978a54481dd1e7be153c7d60f9e72773cd38d77d";
+  src = fetchFromGitHub {
+    owner = "saghul";
+    repo = pname;
+    rev = "aiodns-${version}";
+    sha256 = "1i91a43gsq222r8212jn4m6bxc3fl04z1mf2h7s39nqywxkggvlp";
   };
 
-  propagatedBuildInputs = [ pycares ]
-    ++ lib.optional (pythonOlder "3.7") typing;
+  propagatedBuildInputs = [
+    pycares
+  ] ++ lib.optional (pythonOlder "3.7") [
+    typing
+  ];
 
-  checkPhase = ''
-    ${python.interpreter} tests.py
-  '';
-
-  # 'Could not contact DNS servers'
+  # Could not contact DNS servers
   doCheck = false;
 
+  pythonImportsCheck = [ "aiodns" ];
+
   meta = with lib; {
+    description = "Simple DNS resolver for asyncio";
     homepage = "https://github.com/saghul/aiodns";
     license = licenses.mit;
-    description = "Simple DNS resolver for asyncio";
+    maintainers = with maintainers; [ fab ];
   };
 }
