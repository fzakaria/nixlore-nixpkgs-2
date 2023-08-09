From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.apricot-select: init at 0.6.1
Date: Wed, 09 Aug 2023 05:28:11 +0000
Message-ID: <248087.patch.48a404177384@nixpkgs.nixlore.dev>
In-Reply-To: <248087@nixpkgs.nixlore.dev>
References: <248087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248087/commits/48a4041773846ca48c8e60b22297761dbd65f967
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apricot-select/default.nix | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/apricot-select/default.nix

diff --git a/pkgs/development/python-modules/apricot-select/default.nix b/pkgs/development/python-modules/apricot-select/default.nix
new file mode 100644
index 000000000000..34732fcc1731
--- /dev/null
+++ b/pkgs/development/python-modules/apricot-select/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonRelaxDepsHook
+, numpy
+, scipy
+, numba
+, tqdm
+, scikit-learn
+, torch
+}:
+
+buildPythonPackage {
+  pname = "apricot-select";
+  version = "0.6.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "jmschrei";
+    repo = "apricot";
+    # releases are not tagged, tests missing from pypi archive
+    rev = "bf86e699e6929127ccb5876d8c62c70785390eb0";
+    hash = "sha256-v9BHFxmlbwXVipPze/nV35YijdFBuka3gAl85AlsffQ=";
+  };
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    numba
+    tqdm
+    # depedencies missing from setup.py
+    scikit-learn
+    torch
+  ];
+
+  pythonRemoveDeps = [
+    "nose" # only for tests
+  ];
+
+  doCheck = false; # tests take too long
+
+  pythonImportsCheck = [
+    "apricot"
+  ];
+
+  meta = with lib; {
+    description = "Submodular selection of representative sets for machine learning models";
+    homepage = "https://github.com/jmschrei/apricot";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nickcao ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d7800798c6c..b1f02f9cf9b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -580,6 +580,8 @@ self: super: with self; {
 
   appthreat-vulnerability-db = callPackage ../development/python-modules/appthreat-vulnerability-db { };
 
+  apricot-select = callPackage ../development/python-modules/apricot-select { };
+
   aprslib = callPackage ../development/python-modules/aprslib { };
 
   apscheduler = callPackage ../development/python-modules/apscheduler { };
