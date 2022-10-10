From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.onxmltools: init at 1.11.1
Date: Mon, 10 Oct 2022 19:43:31 +0000
Message-ID: <195402.patch.026f1abb0f98@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/026f1abb0f987c3d471ba2391c1e20dd14538145
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnxmltools/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnxmltools/default.nix

diff --git a/pkgs/development/python-modules/onnxmltools/default.nix b/pkgs/development/python-modules/onnxmltools/default.nix
new file mode 100644
index 000000000000..4f70ec354d20
--- /dev/null
+++ b/pkgs/development/python-modules/onnxmltools/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, numpy
+, onnx
+, skl2onnx
+}: buildPythonPackage rec {
+  pname = "onnxmltools";
+  version = "1.11.1";
+  src = fetchFromGitHub {
+    owner = "onnx";
+    repo = pname;
+    rev = "${version}";
+    hash = "sha256-6NXDRjkrk3O1RysmJ6Vo+kjCzBkfXl1uWKgrJiaU+Fw=";
+  };
+
+  propagatedBuildInputs = [ numpy onnx skl2onnx ];
+
+  # Check stage dependencies broken
+  doCheck = false;
+  # checkInputs = [ pytestCheckHook pyspark lightgbm scipy pandas onxruntime ];
+  meta = with lib; {
+    description = "ONNXMLTools enables conversion of models to ONNX";
+    homepage = "https://github.com/onnx/onnxmltools";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ehllie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed625eea5876..30f13871f1e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6488,6 +6488,8 @@ in {
 
   onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common { };
 
+  onnxmltools = callPackage ../development/python-modules/onnxmltools { };
+
   onnxruntime = callPackage ../development/python-modules/onnxruntime {
     onnxruntime = pkgs.onnxruntime.override {
       python3Packages = self;
