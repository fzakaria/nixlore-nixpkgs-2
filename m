From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Switch to fetchFromGitHub, use pythonOlder
Date: Sun, 11 Oct 2020 20:00:06 +0000
Message-ID: <100273.patch.9651c26b434f@nixpkgs.nixlore.dev>
In-Reply-To: <100273@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273/commits/9651c26b434f047cc4b7d3764ae0591ceee2b902
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use fetchFromGitHub, needed for enabling tests
- Use pythonOlder to match exact requirement of the package
---
 .../python-modules/rich/default.nix           | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index a8a86907dd51..081d144d1ccd 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -1,18 +1,25 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27, typing-extensions, pygments, recommonmark, colorama }:
+{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, pytest, pytestcov, typing-extensions, pygments, recommonmark, colorama }:
 
 buildPythonPackage rec {
   pname = "rich";
   version = "8.0.0";
-  disabled = isPy27;
+  disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "15yz7rcn5cjv233xcvka9vd573pwafl31s6z9ni54r8y4k926l0v";
+  src = fetchFromGitHub {
+    owner = "willmcgugan";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0hv27b22x7dbx1i7nzsd8y8fymmvdak2hcx9242jwk4c1a7jr151";
   };
 
+  postPatch = ''
+   sed -i 's/setuptools.setup(name="rich")/setuptools.setup(name="rich", packages=setuptools.find_packages())/g' setup.py
+  '';
+
   propagatedBuildInputs = [ typing-extensions pygments recommonmark colorama ];
 
-  doCheck = false;
+  checkInputs = [ pytest pytestcov ];
+  checkPhase = "make test";
   pythonImportsCheck = [ "rich" ];
 
   meta = with lib; {
