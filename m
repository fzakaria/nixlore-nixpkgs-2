From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensorflow-addons: init at 0.16.1
Date: Tue, 15 Jun 2021 00:19:42 +0000
Message-ID: <126898.patch.212353aa7932@nixpkgs.nixlore.dev>
In-Reply-To: <126898@nixpkgs.nixlore.dev>
References: <126898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126898/commits/212353aa7932a43f4ee3eedf596b8bbf8e337a1c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorflow-addons/default.nix             | 97 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorflow-addons/default.nix

diff --git a/pkgs/development/python-modules/tensorflow-addons/default.nix b/pkgs/development/python-modules/tensorflow-addons/default.nix
new file mode 100644
index 000000000000..7b4ea70b9a16
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow-addons/default.nix
@@ -0,0 +1,97 @@
+{ lib
+, buildBazelPackage
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, rsync
+, setuptools
+, wheel
+, protobuf
+, packaging
+, tensorflow
+, typeguard
+, pytestCheckHook
+}:
+
+let
+  pname = "tensorflow-addons";
+  version = "0.16.1";
+  format = "setuptools";
+
+  bazel-wheel = buildBazelPackage {
+    name = "${pname}-${version}-py2.py3-none-any.whl";
+
+    src = fetchFromGitHub {
+      owner = "tensorflow";
+      repo = "addons";
+      rev = "v${version}";
+      hash = "sha256-/Jds+/+zUX1jgSrCmFrZpAY3bNx0WRwZa0chNAJo9+I=";
+    };
+
+    nativeBuildInputs = [
+      python
+      rsync
+      setuptools
+      wheel
+    ];
+
+    buildInputs = [
+      protobuf
+    ];
+
+    # https://github.com/tensorflow/addons/blob/master/BUILD
+    bazelTarget = ":build_pip_pkg";
+
+    fetchAttrs = {
+      sha256 = "sha256-1X00azKc3Me6RM7xkM9CB1aNZF4bBDqKb76NXjht/Wk=";
+    };
+
+    TF_CXX11_ABI_FLAG = "0";
+    TF_HEADER_DIR = "${tensorflow}/${python.sitePackages}/tensorflow/include/";
+    TF_SHARED_LIBRARY_DIR = "${tensorflow}/${python.sitePackages}/tensorflow/";
+    TF_SHARED_LIBRARY_NAME = "libtensorflow_framework.so.2";
+
+    buildAttrs = {
+      preBuild = ''
+        patchShebangs .
+      '';
+
+      installPhase = ''
+        export SOURCE_DATE_EPOCH=315532800
+        ./bazel-bin/build_pip_pkg .
+        mv *.whl "$out"
+      '';
+    };
+  };
+
+in buildPythonPackage {
+  inherit pname version;
+  format = "wheel";
+
+  src = bazel-wheel;
+
+  propagatedBuildInputs = [
+    packaging
+    tensorflow
+    typeguard
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "tensorflow_addons/tests"
+  ];
+
+  pythonImportsCheck = [
+    "tensorflow_addons"
+  ];
+
+  meta = with lib; {
+    description = "TensorFlow Addons";
+    homepage = "https://github.com/tensorflow/addons";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03f3147e9769..1c93d3b12d5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9818,6 +9818,8 @@ in {
 
   tensorboardx = callPackage ../development/python-modules/tensorboardx { };
 
+  tensorflow-addons = callPackage ../development/python-modules/tensorflow-addons { };
+
   tensorflow-bin = callPackage ../development/python-modules/tensorflow/bin.nix {
     cudaSupport = pkgs.config.cudaSupport or false;
     cudatoolkit = tensorflow_compat_cudatoolkit;
