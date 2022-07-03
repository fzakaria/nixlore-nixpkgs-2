From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pysmt: 0.9.1.dev132 -> 0.9.5
Date: Sun, 03 Jul 2022 08:33:25 +0000
Message-ID: <179984.patch.37084f74518a@nixpkgs.nixlore.dev>
In-Reply-To: <179984@nixpkgs.nixlore.dev>
References: <179984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179984/commits/37084f74518a0cb91d6fdbed2b54555a5a7432be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmt/default.nix          | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
index 4adb96bf2341..3f003aa9fb05 100644
--- a/pkgs/development/python-modules/pysmt/default.nix
+++ b/pkgs/development/python-modules/pysmt/default.nix
@@ -1,23 +1,31 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pysmt";
-  version = "0.9.1.dev132";
-  format = "wheel"; # dev versions are only distributed as wheels
+  version = "0.9.5";
+  format = "setuptools";
 
-  src = fetchPypi {
-    pname = "PySMT";
-    inherit format version;
-    sha256 = "01iqs7yzms3alf1rdv0gnsnmfp7g8plkjcdqbari258zp4llf6x7";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pysmt";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-cE+WmKzggYof/olxQb5M7xPsBONr39KdjOTG4ofYPUM=";
   };
 
-  # No tests present, only GitHub release which is 0.9.0
-  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+  ];
 
-  pythonImportsCheck = [ "pysmt" ];
+  pythonImportsCheck = [
+    "pysmt"
+  ];
 
   meta = with lib; {
     description = "Python library for SMT formulae manipulation and solving";
