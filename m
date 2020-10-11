From: "Thilo Uttendorfer" <tlo@sengaya.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove coverage tests, formatting
Date: Sun, 11 Oct 2020 20:00:07 +0000
Message-ID: <100273.patch.d81c52bd167b@nixpkgs.nixlore.dev>
In-Reply-To: <100273@nixpkgs.nixlore.dev>
References: <100273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100273/commits/d81c52bd167be5e9400f6c17e5a8dddaadf40e07
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index 081d144d1ccd..7d6e8c7f0b0d 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, pytest, pytestcov, typing-extensions, pygments, recommonmark, colorama }:
+{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, pytest, typing-extensions, pygments, recommonmark, colorama }:
 
 buildPythonPackage rec {
   pname = "rich";
@@ -13,13 +13,13 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-   sed -i 's/setuptools.setup(name="rich")/setuptools.setup(name="rich", packages=setuptools.find_packages())/g' setup.py
+    sed -i 's/setuptools.setup(name="rich")/setuptools.setup(name="rich", packages=setuptools.find_packages())/g' setup.py
   '';
 
   propagatedBuildInputs = [ typing-extensions pygments recommonmark colorama ];
 
-  checkInputs = [ pytest pytestcov ];
-  checkPhase = "make test";
+  checkInputs = [ pytest ];
+  checkPhase = "pytest";
   pythonImportsCheck = [ "rich" ];
 
   meta = with lib; {
