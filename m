From: "Greg Hale" <ghale@octoml.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] onnxconverter-common: init at 1.7.0
Date: Fri, 09 Oct 2020 16:14:39 +0000
Message-ID: <100093.patch.775e44c86f3b@nixpkgs.nixlore.dev>
In-Reply-To: <100093@nixpkgs.nixlore.dev>
References: <100093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100093/commits/775e44c86f3b1b93cb3a650b0008224bb25035ed
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onnxconverter-common/default.nix          | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnxconverter-common/default.nix

diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
new file mode 100644
index 000000000000..484de1404324
--- /dev/null
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchPypi, protobuf, numpy, requests, onnx }:
+
+buildPythonPackage rec {
+  pname = "onnxconverter_common";
+  version = "1.7.0";
+
+  propagatedBuildInputs = [ protobuf numpy requests onnx ];
+  format = "wheel";
+  src = fetchPypi {
+    inherit pname version;
+    format = "wheel";
+    sha256 = "1mgfxvcii4h6d7z2zbr5979aajhdblayfpaakm0vv9ka313i0dvd";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/microsoft/onnxconverter-common/";
+    description = "functions and utilities for converting from variousAI frameworks to ONNX";
+    license = licenses.mit;
+    maintainers = with maintainers; [ imalsogreg ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c334f9ab1a3b..612762abd691 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4163,6 +4163,8 @@ in {
 
   onnx = callPackage ../development/python-modules/onnx { };
 
+  onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common { };
+
   openant = callPackage ../development/python-modules/openant { };
 
   openapi-spec-validator = callPackage ../development/python-modules/openapi-spec-validator { };
