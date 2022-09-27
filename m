From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.onnxconverter-common: init at 1.12.2
Date: Tue, 27 Sep 2022 14:07:45 +0000
Message-ID: <193188.patch.bb5ecb5736fd@nixpkgs.nixlore.dev>
In-Reply-To: <193188@nixpkgs.nixlore.dev>
References: <193188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193188/commits/bb5ecb5736fdaf6b0159d96bf51429c764f6b6a3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onnxconverter-common/default.nix          | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnxconverter-common/default.nix

diff --git a/pkgs/development/python-modules/onnxconverter-common/default.nix b/pkgs/development/python-modules/onnxconverter-common/default.nix
new file mode 100644
index 000000000000..89fefb38dee0
--- /dev/null
+++ b/pkgs/development/python-modules/onnxconverter-common/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, packaging
+, protobuf
+, onnx
+, unittestCheckHook
+, onnxruntime
+}:
+
+buildPythonPackage {
+  pname = "onnxconverter-common";
+  version = "1.12.2"; # Upstream no longer seems to push tags
+
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "onnxconverter-common";
+    rev = "814cdf494d987900d30b16971c0e8334aaca9ae6";
+    hash = "sha256-XA/kl8aT1wLthl1bMihtv/1ELOW1sGO/It5XfJtD+sY=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    packaging # undeclared dependency
+    protobuf
+    onnx
+  ];
+
+  checkInputs = [
+    onnxruntime
+    unittestCheckHook
+  ];
+
+  unittestFlagsArray = [ "-s" "tests" ];
+
+  # Failing tests
+  # https://github.com/microsoft/onnxconverter-common/issues/242
+  doCheck = false;
+
+  meta = {
+    description = "ONNX Converter and Optimization Tools";
+    maintainers = with lib.maintainers; [ fridh ];
+    license = with lib.licenses; [ mit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 11b03a2c08d1..5c67515f98e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6372,6 +6372,8 @@ in {
 
   onnx = callPackage ../development/python-modules/onnx { };
 
+  onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common { };
+
   onnxruntime = (toPythonModule (pkgs.onnxruntime.override {
     python3Packages = self;
     pythonSupport = true;
