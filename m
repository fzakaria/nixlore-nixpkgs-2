From: "Mateen Ulhaq" <mulhaq2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.accelerate: init at 0.16.0
Date: Sun, 05 Feb 2023 06:48:41 +0000
Message-ID: <214694.patch.b447ddeec57f@nixpkgs.nixlore.dev>
In-Reply-To: <214694@nixpkgs.nixlore.dev>
References: <214694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214694/commits/b447ddeec57fccc85b6a065499a39d7a1bcf8698
X-GitHub-Login: YodaEmbedding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/accelerate/default.nix     | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/accelerate/default.nix

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
new file mode 100644
index 000000000000..6a95dee50ed4
--- /dev/null
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, datasets
+, evaluate
+, numpy
+, packaging
+, psutil
+, pyyaml
+, pytestCheckHook
+, torch
+}:
+
+buildPythonPackage rec {
+  pname = "accelerate";
+  version = "0.16.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0T4w8+bev7Rsrae5Ma+FVgYZtqaoOdDK/uq27XxqSY0=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    packaging
+    psutil
+    pyyaml
+    torch
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    datasets
+    evaluate
+  ];
+
+  pythonImportsCheck = [
+    "accelerate"
+  ];
+
+  meta = with lib; {
+    description = "A simple way to train and use PyTorch models with multi-GPU, TPU, mixed-precision";
+    homepage = "https://github.com/huggingface/accelerate";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ YodaEmbedding ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46e0bed48eb9..87ec0344b067 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20,6 +20,8 @@ self: super: with self; {
 
   absl-py = callPackage ../development/python-modules/absl-py { };
 
+  accelerate = callPackage ../development/python-modules/accelerate { };
+
   accuweather = callPackage ../development/python-modules/accuweather { };
 
   accupy = callPackage ../development/python-modules/accupy { };
