From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python310Packages.torchsde: init at 0.2.4
Date: Tue, 16 May 2023 13:50:33 +0000
Message-ID: <232238.patch.cb493f5d1284@nixpkgs.nixlore.dev>
In-Reply-To: <232238@nixpkgs.nixlore.dev>
References: <232238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232238/commits/cb493f5d128407f6d3d655e532ffdcc21e3c52c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchsde/default.nix       | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchsde/default.nix

diff --git a/pkgs/development/python-modules/torchsde/default.nix b/pkgs/development/python-modules/torchsde/default.nix
new file mode 100644
index 000000000000..30e5a1235ddd
--- /dev/null
+++ b/pkgs/development/python-modules/torchsde/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# build-system
+, setuptools
+
+# dependencies
+, boltons
+, numpy
+, scipy
+, torch
+, trampoline
+
+# tests
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "torchsde";
+  version = "0.2.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "google-research";
+    repo = "torchsde";
+    rev = "v${version}";
+    hash = "sha256-qQ7oswm0qTdq1xpQElt5cd3K0zskH+H/lgyEnxbCqsI=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "numpy==1.19.*" "numpy" \
+      --replace "scipy==1.5.*" "scipy"
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    boltons
+    numpy
+    scipy
+    torch
+    trampoline
+  ];
+
+  pythonImportsCheck = [ "torchsde" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # RuntimeError: a view of a leaf Variable that requires grad is being used in an in-place operation.
+    "test_adjoint"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/google-research/torchsde/releases/tag/v${version}";
+    description = "Differentiable SDE solvers with GPU support and efficient sensitivity analysis";
+    homepage = "https://github.com/google-research/torchsde";
+    license = licenses.asl20;
+    maintainers = teams.tts.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 739a70269840..ec38b8a1d62b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12161,6 +12161,8 @@ self: super: with self; {
 
   torchlibrosa = callPackage ../development/python-modules/torchlibrosa { };
 
+  torchsde = callPackage ../development/python-modules/torchsde { };
+
   torchvision = callPackage ../development/python-modules/torchvision { };
 
   torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix { };
