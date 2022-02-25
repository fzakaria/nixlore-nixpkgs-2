From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bravado-core: pin jsonschema to fix build
Date: Fri, 25 Feb 2022 23:08:46 +0000
Message-ID: <161896.patch.0cf8a74c8f0a@nixpkgs.nixlore.dev>
In-Reply-To: <161896@nixpkgs.nixlore.dev>
References: <161896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161896/commits/0cf8a74c8f0a00d3f5148d74da5999921c2256a1
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bravado-core/default.nix   | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
index 24db42b7a74f..7db990fdc98a 100644
--- a/pkgs/development/python-modules/bravado-core/default.nix
+++ b/pkgs/development/python-modules/bravado-core/default.nix
@@ -1,8 +1,32 @@
-{ lib, buildPythonPackage, fetchFromGitHub, python-dateutil, jsonref, jsonschema,
+{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, python-dateutil, jsonref, jsonschema,
   pyyaml, simplejson, six, pytz, msgpack, swagger-spec-validator, rfc3987,
   strict-rfc3339, webcolors, mypy-extensions, jsonpointer, idna, pytest, mock,
   pytest-benchmark, isPy27, enum34 }:
 
+let
+  jsonschema320 = jsonschema.overridePythonAttrs (oldAttrs: rec {
+    version = "3.2.0";
+
+    src = fetchPypi {
+      inherit (oldAttrs) pname;
+      inherit version;
+      hash = "sha256-yKhbKNN3zHc35G4tnytPRO48Dh3qxr9G3e/HGH0weXo=";
+    };
+
+    SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+    doCheck = false;
+  });
+
+  swagger-spec-validator' = swagger-spec-validator.overridePythonAttrs (oldAttrs: rec {
+    propagatedBuildInputs = [
+      pyyaml
+      jsonschema320
+      six
+    ];
+  });
+in
+
 buildPythonPackage rec {
   pname = "bravado-core";
   version = "5.17.0";
@@ -26,13 +50,13 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     python-dateutil
     jsonref
-    jsonschema
+    jsonschema320
     pyyaml
     simplejson
     six
     pytz
     msgpack
-    swagger-spec-validator
+    swagger-spec-validator'
 
     # the following 3 packages are included when jsonschema (3.2) is installed
     # as jsonschema[format], which reflects what happens in setup.py
