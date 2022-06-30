From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.resampy: switch to pytestCheckHook
Date: Thu, 30 Jun 2022 19:56:52 +0000
Message-ID: <179746.patch.30ab1697a9c4@nixpkgs.nixlore.dev>
In-Reply-To: <179746@nixpkgs.nixlore.dev>
References: <179746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179746/commits/30ab1697a9c4f08cefb845f1eb2438154ac8d7d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pythonImportsCheck
- remove coverage
- disable on older Python releases
---
 .../python-modules/resampy/default.nix        | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/resampy/default.nix b/pkgs/development/python-modules/resampy/default.nix
index f687690b6129..151d5ee97b61 100644
--- a/pkgs/development/python-modules/resampy/default.nix
+++ b/pkgs/development/python-modules/resampy/default.nix
@@ -1,38 +1,52 @@
 { lib
 , buildPythonPackage
+, cython
 , fetchFromGitHub
-, pytest
-, pytest-cov
+, numba
 , numpy
+, pytestCheckHook
+, pythonOlder
 , scipy
-, cython
-, numba
-, six
 }:
 
 buildPythonPackage rec {
   pname = "resampy";
   version = "0.3.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
-  # No tests in PyPi Archive
   src = fetchFromGitHub {
     owner = "bmcfee";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-OVj5dQafIoKeA04yTGBKTinldMjEccxrdiuRFIvRzcE=";
+    hash = "sha256-OVj5dQafIoKeA04yTGBKTinldMjEccxrdiuRFIvRzcE=";
   };
 
-  checkInputs = [ pytest pytest-cov ];
-  propagatedBuildInputs = [ numpy scipy cython numba six ];
+  propagatedBuildInputs = [
+    numpy
+    cython
+    numba
+  ];
 
-  checkPhase = ''
-    pytest tests
+  checkInputs = [
+    pytestCheckHook
+    scipy
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace " --cov-report term-missing --cov resampy --cov-report=xml" ""
   '';
 
+  pythonImportsCheck = [
+    "resampy"
+  ];
+
   meta = with lib; {
-    homepage = "https://github.com/bmcfee/resampy";
     description = "Efficient signal resampling";
+    homepage = "https://github.com/bmcfee/resampy";
     license = licenses.isc;
+    maintainers = with maintainers; [ ];
   };
-
 }
