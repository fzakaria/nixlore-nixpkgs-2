From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python310Packages.dtschema: modernize
Date: Sat, 04 Mar 2023 15:13:33 +0000
Message-ID: <219511.patch.046c0a144709@nixpkgs.nixlore.dev>
In-Reply-To: <219511@nixpkgs.nixlore.dev>
References: <219511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219511/commits/046c0a144709a70d0dba1c4e455f18250c4b4342
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtschema/default.nix       | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index cb043872a82c..f2212d8c9c78 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -1,34 +1,42 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, git
-, ruamel-yaml
+, fetchFromGitHub
 , jsonschema
+, pythonOlder
 , rfc3987
-, setuptools
+, ruamel-yaml
 , setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "dtschema";
-  version = "2022.1";
+  version = "2022.01";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-G5KzuaMbbkuLK+cNvzBld1UwvExS6ZGVW2e+GXQRFMU=";
+  src = fetchFromGitHub {
+    owner = "devicetree-org";
+    repo = "dt-schema";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-wwlXIM/eO3dII/qQpkAGLT3/15rBLi7ZiNtqYFf7Li4=";
   };
 
-  nativeBuildInputs = [ setuptools-scm git ];
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
-    setuptools
-    ruamel-yaml
     jsonschema
     rfc3987
+    ruamel-yaml
   ];
 
+  # Module has no tests
+  doCheck = false;
+
   pythonImportsCheck = [
     "dtschema"
   ];
