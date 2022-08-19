From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.scikits-odes: Mark as broken
Date: Fri, 19 Aug 2022 07:00:27 +0000
Message-ID: <187397.patch.c2a2282689e0@nixpkgs.nixlore.dev>
In-Reply-To: <187397@nixpkgs.nixlore.dev>
References: <187397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187397/commits/c2a2282689e0b1ae5ce5fc6ab160adb60f068ce5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikits-odes/default.nix         | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scikits-odes/default.nix b/pkgs/development/python-modules/scikits-odes/default.nix
index 21baa7bfa37e..7cda3c54bbbf 100644
--- a/pkgs/development/python-modules/scikits-odes/default.nix
+++ b/pkgs/development/python-modules/scikits-odes/default.nix
@@ -2,10 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , cython
-, enum34
 , gfortran
-, isPy27
-, isPy3k
 , numpy
 , pytest
 , python
@@ -17,8 +14,6 @@ buildPythonPackage rec {
   pname = "scikits.odes";
   version = "2.6.4";
 
-  disabled = isPy27;
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-fS9E0kO+ZEcGjiWQPAQHa52zOz9RafNSBPNKypm0GhA=";
@@ -33,10 +28,11 @@ buildPythonPackage rec {
     numpy
     sundials
     scipy
-  ] ++ lib.optionals (!isPy3k) [ enum34 ];
+  ];
+
+  checkInputs = [ pytestCheckHook ];
 
   doCheck = true;
-  checkInputs = [ pytest ];
 
   checkPhase = ''
     cd $out/${python.sitePackages}/scikits/odes/tests
@@ -49,5 +45,8 @@ buildPythonPackage rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ idontgetoutmuch ];
     platforms = [ "aarch64-linux" "x86_64-linux" "x86_64-darwin" ];
+    # Build fails with sundials 6.3.0
+    # https://github.com/bmcage/odes/issues/138
+    broken = true;
   };
 }
