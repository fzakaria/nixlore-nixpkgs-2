From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyod: init at 1.1.0
Date: Sat, 07 Oct 2023 18:22:09 +0000
Message-ID: <259610.patch.4832011de4ca@nixpkgs.nixlore.dev>
In-Reply-To: <259610@nixpkgs.nixlore.dev>
References: <259610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259610/commits/4832011de4ca62e1ebee4c5f93e6c0029e11d0e2
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyod/default.nix           | 98 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyod/default.nix

diff --git a/pkgs/development/python-modules/pyod/default.nix b/pkgs/development/python-modules/pyod/default.nix
new file mode 100644
index 000000000000..4927055d45c2
--- /dev/null
+++ b/pkgs/development/python-modules/pyod/default.nix
@@ -0,0 +1,98 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, fetchpatch
+, joblib
+, matplotlib
+, numba
+, numpy
+, scikit-learn
+, scipy
+, six
+, pytestCheckHook
+, pandas
+, torch
+, statsmodels
+, xgboost
+}:
+
+buildPythonPackage rec {
+  pname = "pyod";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "yzhao062";
+    repo = "pyod";
+    rev = "v${version}";
+    hash = "sha256-nPFoN6Zd7kI2dVNGynidGy95n8zudpgLPGznohP7f4Q=";
+  };
+
+  patches = [
+    # Fix ImportError: cannot import name 'DistanceMetric' from 'sklearn.neighbors' error
+    (fetchpatch {
+      name = "fix-sklearn-distancemetric.patch";
+      url = "https://github.com/yzhao062/pyod/pull/513/commits/55ff0d45545da60237642d6d52d086ea4e33cd08.patch";
+      sha256 = "sha256-kMSYnMvXn2rEIuNHr1GjskF25yyzEh9UrVeSW3xnb0k=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    joblib
+    matplotlib
+    numba
+    numpy
+    scikit-learn
+    scipy
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pandas
+    torch
+    statsmodels
+    xgboost
+    # tensorflow - uncomment when fixed
+    # not in nixpkgs
+    # suod
+    # combo
+    # pythresh
+  ];
+
+  disabledTestPaths = [
+    # tensorflow required
+    "pyod/test/test_alad.py"
+    "pyod/test/test_anogan.py"
+    "pyod/test/test_auto_encoder.py"
+    "pyod/test/test_deepsvdd.py"
+    "pyod/test/test_mo_gaal.py"
+    "pyod/test/test_so_gaal.py"
+    "pyod/test/test_vae.py"
+
+    # combo required
+    "pyod/test/test_combination.py"
+    "pyod/test/test_feature_bagging.py"
+
+    # suod required
+    "pyod/test/test_suod.py"
+
+    # pythresh required
+    "pyod/test/test_thresholds.py"
+  ];
+
+  pythonImportsCheck = [ "pyod" ];
+
+  meta = with lib; {
+    description = "A Comprehensive and Scalable Python Library for Outlier Detection (Anomaly Detection";
+    homepage = "https://github.com/yzhao062/pyod";
+    changelog = "https://github.com/yzhao062/pyod/blob/${src.rev}/CHANGES.txt";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ mbalatsko ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0bd6bfa9719..d7d9aa23ea7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9109,6 +9109,8 @@ self: super: with self; {
 
   pynx584 = callPackage ../development/python-modules/pynx584 { };
 
+  pyod = callPackage ../development/python-modules/pyod { };
+
   pyorthanc = callPackage ../development/python-modules/pyorthanc { };
 
   pyoutbreaksnearme = callPackage ../development/python-modules/pyoutbreaksnearme { };
