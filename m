From: "rxiao" <ran.xiao@silverpond.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.mmengine: init at 0.7.3
Date: Mon, 22 May 2023 04:44:13 +0000
Message-ID: <233348.patch.4bbf9b2f68e4@nixpkgs.nixlore.dev>
In-Reply-To: <233348@nixpkgs.nixlore.dev>
References: <233348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233348/commits/4bbf9b2f68e480b3fe9a18a06fdf9baf060e935a
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mmengine/default.nix       | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/mmengine/default.nix

diff --git a/pkgs/development/python-modules/mmengine/default.nix b/pkgs/development/python-modules/mmengine/default.nix
new file mode 100644
index 000000000000..3771cfc77f50
--- /dev/null
+++ b/pkgs/development/python-modules/mmengine/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
+, torch
+, opencv4
+, yapf
+, coverage
+, mlflow
+, lmdb
+, matplotlib
+, numpy
+, pyyaml
+, rich
+, termcolor
+, addict
+, parameterized
+}:
+
+buildPythonPackage rec {
+  pname = "mmengine";
+  version = "0.7.3";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "open-mmlab";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ook85XWosxbvshsQxZEoAWI/Ugl2uSO8zoNJ5EuuW1E=";
+  };
+
+  # tests are disabled due to sandbox env.
+  disabledTests = [
+    "test_fileclient"
+    "test_http_backend"
+    "test_misc"
+  ];
+
+  nativeBuildInputs = [ pytestCheckHook ];
+
+  nativeCheckInputs = [
+    coverage
+    lmdb
+    mlflow
+    torch
+    parameterized
+  ];
+
+  propagatedBuildInputs = [
+    addict
+    matplotlib
+    numpy
+    pyyaml
+    rich
+    termcolor
+    yapf
+    opencv4
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  pythonImportsCheck = [
+    "mmengine"
+  ];
+
+  meta = with lib; {
+    description = "a foundational library for training deep learning models based on PyTorch";
+    homepage = "https://github.com/open-mmlab/mmengine";
+    changelog = "https://github.com/open-mmlab/mmengine/releases/tag/v${version}";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ rxiao ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c79c80eade01..2afa62866499 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6299,6 +6299,8 @@ self: super: with self; {
 
   mmcv = callPackage ../development/python-modules/mmcv { };
 
+  mmengine = callPackage ../development/python-modules/mmengine { };
+
   mmh3 = callPackage ../development/python-modules/mmh3 { };
 
   mmpython = callPackage ../development/python-modules/mmpython { };
