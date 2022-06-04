From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.softlayer: 5.9.9 -> unstable-2022-05-31
Date: Sat, 04 Jun 2022 20:16:05 +0000
Message-ID: <176287.patch.b1595423bee7@nixpkgs.nixlore.dev>
In-Reply-To: <176287@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287/commits/b1595423bee7efb6cc7c633fd9287d4ab90ee248
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/softlayer/default.nix      | 37 ++++++++++++-------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
index b66009639773..22deb2c12f84 100644
--- a/pkgs/development/python-modules/softlayer/default.nix
+++ b/pkgs/development/python-modules/softlayer/default.nix
@@ -3,54 +3,65 @@
 , buildPythonPackage
 , click
 , fetchFromGitHub
-, mock
+, prettytable
 , prompt-toolkit
-, ptable
 , pygments
 , pytestCheckHook
 , pythonOlder
 , requests
-, sphinx
-, testtools
+, rich
+, softlayer-zeep
 , tkinter
 , urllib3
 }:
 
 buildPythonPackage rec {
   pname = "softlayer";
-  version = "5.9.9";
-  disabled = pythonOlder "3.5";
+  version = "unstable-2022-05-31";
+  disabled = pythonOlder "3.6";
+
+  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = "softlayer-python";
-    rev = "v${version}";
-    sha256 = "sha256-LskPz5KXOi7olb3+DUP9uEFESQeo6ec/ZLx9B/w6Ni0=";
+    rev = "dae2ec73563a740c4670cc0718fd4b90c6d42eed";
+    hash = "sha256-JfdCm+Q40Nrt73R9w9bNMoUMrhDPP6Do0Lj1tXaznpw=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "==" ">="
+  '';
+
   propagatedBuildInputs = [
     click
+    prettytable
     prompt-toolkit
-    ptable
     pygments
     requests
+    rich
     urllib3
   ];
 
   checkInputs = [
-    mock
     pytestCheckHook
-    sphinx
-    testtools
+    softlayer-zeep
     tkinter
   ];
 
+  disabledTestPaths = [
+    # requires network access
+    "tests/transports/soap_tests.py"
+  ];
+
   pythonImportsCheck = [ "SoftLayer" ];
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
+    broken = stdenv.isDarwin;
     description = "Python libraries that assist in calling the SoftLayer API";
     homepage = "https://github.com/softlayer/softlayer-python";
+    changelog = "https://github.com/softlayer/softlayer-python/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
