From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.python-keystoneclient: disable on older Python releases
Date: Sat, 21 May 2022 14:13:48 +0000
Message-ID: <173888.patch.f627a79591e3@nixpkgs.nixlore.dev>
In-Reply-To: <173888@nixpkgs.nixlore.dev>
References: <173888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173888/commits/f627a79591e3f0d2ed884de7925a25cb4eedef74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-keystoneclient/default.nix   | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-keystoneclient/default.nix b/pkgs/development/python-modules/python-keystoneclient/default.nix
index 07a0abed4dad..470e0734ddaa 100644
--- a/pkgs/development/python-modules/python-keystoneclient/default.nix
+++ b/pkgs/development/python-modules/python-keystoneclient/default.nix
@@ -6,6 +6,7 @@
 , oslo-config
 , oslo-serialization
 , pbr
+, pythonOlder
 , requests-mock
 , stestr
 , testresources
@@ -15,10 +16,13 @@
 buildPythonPackage rec {
   pname = "python-keystoneclient";
   version = "4.5.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-bX8FxpLn2yaSd4KEx3mubOqLIVmRS0QXpfoL/qHinNw=";
+    hash = "sha256-bX8FxpLn2yaSd4KEx3mubOqLIVmRS0QXpfoL/qHinNw=";
   };
 
   propagatedBuildInputs = [
@@ -40,7 +44,9 @@ buildPythonPackage rec {
     stestr run
   '';
 
-  pythonImportsCheck = [ "keystoneclient" ];
+  pythonImportsCheck = [
+    "keystoneclient"
+  ];
 
   meta = with lib; {
     description = "Client Library for OpenStack Identity";
