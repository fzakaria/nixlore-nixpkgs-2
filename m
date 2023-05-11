From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.strictyaml: update disabled
Date: Thu, 11 May 2023 20:44:12 +0000
Message-ID: <231350.patch.438bda88b8d7@nixpkgs.nixlore.dev>
In-Reply-To: <231350@nixpkgs.nixlore.dev>
References: <231350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231350/commits/438bda88b8d7a261d402d02849858a356fecdd79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/strictyaml/default.nix     | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/strictyaml/default.nix b/pkgs/development/python-modules/strictyaml/default.nix
index 74c3ae62a356..117fb68148f5 100644
--- a/pkgs/development/python-modules/strictyaml/default.nix
+++ b/pkgs/development/python-modules/strictyaml/default.nix
@@ -1,15 +1,17 @@
-{ buildPythonPackage
-, lib
+{ lib
+, buildPythonPackage
 , fetchPypi
-, isPy27
+, pythonOlder
 , ruamel-yaml
 , python-dateutil
 }:
 
 buildPythonPackage rec {
-  version = "1.7.3";
   pname = "strictyaml";
-  disabled = isPy27;
+  version = "1.7.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
@@ -21,12 +23,18 @@ buildPythonPackage rec {
       --replace "ruamel.yaml==0.17.4" "ruamel.yaml"
   '';
 
-  propagatedBuildInputs = [ ruamel-yaml python-dateutil ];
+  propagatedBuildInputs = [
+    ruamel-yaml
+    python-dateutil
+  ];
 
   # Library tested with external tool
   # https://hitchdev.com/approach/contributing-to-hitch-libraries/
   doCheck = false;
-  pythonImportsCheck = [ "strictyaml" ];
+
+  pythonImportsCheck = [
+    "strictyaml"
+  ];
 
   meta = with lib; {
     description = "Strict, typed YAML parser";
