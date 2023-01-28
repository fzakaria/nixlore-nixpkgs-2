From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.tensorflow-io: pre-init at 0.30.0
Date: Sat, 28 Jan 2023 19:40:46 +0000
Message-ID: <213214.patch.06a64bdcbd29@nixpkgs.nixlore.dev>
In-Reply-To: <213214@nixpkgs.nixlore.dev>
References: <213214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213214/commits/06a64bdcbd29091a6fc98919d05c8cbdac7fe925
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
ERROR: no such package '@lint_dependencies//': pip_import failed:  (Traceback (most recent call last):
---
 .../python-modules/tensorflow-io/default.nix  | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorflow-io/default.nix

diff --git a/pkgs/development/python-modules/tensorflow-io/default.nix b/pkgs/development/python-modules/tensorflow-io/default.nix
new file mode 100644
index 000000000000..ebe830ddb5bb
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow-io/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, buildBazelPackage
+, bazel_5
+, python
+, absl-py
+, setuptools
+, wheel
+}:
+
+let
+  pname = "tensorflow-io";
+  version = "0.30.0";
+  bazel-wheel = buildBazelPackage {
+    name = "${pname}-${version}-py2.py3-none-any.whl";
+    src = fetchFromGitHub {
+      owner = "tensorflow";
+      repo = "io";
+      rev = "v${version}";
+      hash = "sha256-SeXw9MES7tyMQ34jR9NHtO3S+y6nsvU6z0JCjj0r6Mk=";
+    };
+    postPatch = ''
+      # Pins 5.1.1, we've got 5.4.0
+      rm -f .bazelversion
+    '';
+
+    nativeBuildInputs = [
+      setuptools
+      wheel
+      absl-py
+    ];
+    bazel = bazel_5;
+
+    # why does it not take a list?
+    bazelTarget = "//tensorflow_io/... //tensorflow_io_gcs_filesystem/...";
+
+    fetchAttrs = {
+      sha256 = "";
+    };
+
+    buildAttrs = {
+      preBuild = ''
+        patchShebangs .
+      '';
+      installPhase = ''
+        # TODO: cf. tf-probability or something
+        # ...
+        mv *.whl "$out"
+      '';
+    };
+  };
+in
+buildPythonPackage {
+  inherit pname version;
+
+  src = bazel-wheel;
+
+  meta = with lib; {
+    description = "Dataset, streaming, and file system extensions maintained by TensorFlow SIG-IO";
+    homepage = "https://www.tensorflow.org/io";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e21a89c4d8bf..eca00126f235 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11214,6 +11214,8 @@ self: super: with self; {
 
   tensorflow-estimator = callPackage ../development/python-modules/tensorflow-estimator { };
 
+  tensorflow-io = callPackage ../development/python-modules/tensorflow-io { };
+
   tensorflow-metadata = callPackage ../development/python-modules/tensorflow-metadata { };
 
   tensorflow-probability = callPackage ../development/python-modules/tensorflow-probability { };
