From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.setuptoolsTrial: remove pytest-runner
Date: Sat, 10 Jun 2023 16:16:23 +0000
Message-ID: <237067.patch.f938b6d1f8d7@nixpkgs.nixlore.dev>
In-Reply-To: <237067@nixpkgs.nixlore.dev>
References: <237067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237067/commits/f938b6d1f8d74751fd80070b9eec07c7829b1196
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setuptoolstrial/default.nix               | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/setuptoolstrial/default.nix b/pkgs/development/python-modules/setuptoolstrial/default.nix
index f959458d2653..9304fee0e423 100644
--- a/pkgs/development/python-modules/setuptoolstrial/default.nix
+++ b/pkgs/development/python-modules/setuptoolstrial/default.nix
@@ -1,38 +1,38 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pytest
-, virtualenv
-, pytest-runner
-, pytest-virtualenv
+, pythonOlder
 , twisted
-, pathlib2
 }:
 
 buildPythonPackage rec {
-  pname = "setuptools_trial";
+  pname = "setuptools-trial";
   version = "0.6.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "14220f8f761c48ba1e2526f087195077cf54fad7098b382ce220422f0ff59b12";
+    pname = "setuptools_trial";
+    inherit version;
+    hash = "sha256-FCIPj3YcSLoeJSbwhxlQd89U+tcJizgs4iBCLw/1mxI=";
   };
 
-  buildInputs = [ pytest virtualenv pytest-runner pytest-virtualenv ];
-  propagatedBuildInputs = [ twisted pathlib2 ];
-
-  postPatch = ''
-    sed -i '12,$d' tests/test_main.py
-  '';
+  propagatedBuildInputs = [
+    twisted
+  ];
 
   # Couldn't get tests working
   doCheck = false;
 
+  pythonImportsCheck = [
+    "setuptools_trial"
+  ];
+
   meta = with lib; {
-    description = "Setuptools plugin that makes unit tests execute with trial instead of pyunit.";
+    description = "Setuptools plugin that makes unit tests execute with trial instead of pyunit";
     homepage = "https://github.com/rutsky/setuptools-trial";
     license = licenses.bsd2;
     maintainers = with maintainers; [ ryansydnor ];
   };
-
 }
