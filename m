From: "Dominik Michael Rauh" <dmrauh@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] simpy: add missing dependencies
Date: Tue, 16 Jun 2020 11:09:17 +0000
Message-ID: <90596.patch.c2eb932e31a6@nixpkgs.nixlore.dev>
In-Reply-To: <90596@nixpkgs.nixlore.dev>
References: <90596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90596/commits/c2eb932e31a6821a20791aa750dc7e67cb0d6113
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simpy/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
index bcf853e999ce..fdc8d95484a8 100644
--- a/pkgs/development/python-modules/simpy/default.nix
+++ b/pkgs/development/python-modules/simpy/default.nix
@@ -1,4 +1,5 @@
-{ buildPythonPackage, fetchPypi, lib }:
+{ buildPythonPackage, fetchPypi, lib, pytestCheckHook, setuptools
+, setuptools_scm }:
 
 buildPythonPackage rec {
   pname = "simpy";
@@ -9,10 +10,16 @@ buildPythonPackage rec {
     sha256 = "dd8c16ca3cff1574c99fe9f5ea4019c631c327f2bdc842e8b1a5c55f5e3e9d27";
   };
 
+  nativeBuildInputs = [ setuptools_scm setuptools ];
+
+  propagatedBuildInputs = [ setuptools ];
+
+  checkInputs = [ pytestCheckHook ];
+
   meta = with lib; {
     homepage = "https://simpy.readthedocs.io/en/latest/";
     description = "A process-based discrete-event simulation framework based on standard Python.";
     license = [ licenses.mit ];
-    maintainers = with maintainers; [ shlevy ];
+    maintainers = with maintainers; [ dmrauh shlevy ];
   };
 }
