From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tf-models-official: init at 2.8.0
Date: Tue, 15 Jun 2021 00:19:43 +0000
Message-ID: <126898.patch.1fc678cb911d@nixpkgs.nixlore.dev>
In-Reply-To: <126898@nixpkgs.nixlore.dev>
References: <126898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126898/commits/1fc678cb911d9cb6f7ba6f0d83553c6d3dc25bf8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tf-models-official/default.nix            | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/tf-models-official/default.nix

diff --git a/pkgs/development/python-modules/tf-models-official/default.nix b/pkgs/development/python-modules/tf-models-official/default.nix
new file mode 100644
index 000000000000..c7f4c70a9eea
--- /dev/null
+++ b/pkgs/development/python-modules/tf-models-official/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, gin-config
+, google-api-python-client
+, kaggle
+, numpy
+, pandas
+, py-cpuinfo
+, pycocotools
+, pyyaml
+, sentencepiece
+, seqeval
+, tensorflow
+, tensorflow-addons
+, tensorflow-datasets
+}:
+
+buildPythonPackage rec {
+  pname = "tf-models-official";
+  version = "2.8.0";
+  format = "wheel";
+
+  src = fetchPypi {
+    pname = "tf_models_official";
+    inherit version;
+    sha256 = "sha256-HlhQaSAlUPRBaMYhgISYeSDuHpvny8AoLjjoUm77U7M=";
+    format = "wheel";
+  };
+
+  # https://github.com/tensorflow/models/blob/master/official/requirements.txt
+  propagatedBuildInputs = [
+    gin-config
+    google-api-python-client
+    kaggle
+    numpy
+    pandas
+    py-cpuinfo
+    pycocotools
+    pyyaml
+    sentencepiece
+    seqeval
+    tensorflow
+    tensorflow-addons
+    tensorflow-datasets
+  ];
+
+  meta = with lib; {
+    description = "TensorFlow Official Models";
+    homepage = "https://github.com/tensorflow/models";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c93d3b12d5f..4c2c4311c8a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9918,6 +9918,8 @@ in {
 
   textwrap3 = callPackage ../development/python-modules/textwrap3 { };
 
+  tf-models-official = callPackage ../development/python-modules/tf-models-official { };
+
   tflearn = callPackage ../development/python-modules/tflearn { };
 
   tgcrypto = callPackage ../development/python-modules/tgcrypto { };
