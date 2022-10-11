From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.gpytorch: init at 1.10.0
Date: Tue, 11 Oct 2022 13:52:42 +0000
Message-ID: <195526.patch.23de81b0b3e2@nixpkgs.nixlore.dev>
In-Reply-To: <195526@nixpkgs.nixlore.dev>
References: <195526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195526/commits/23de81b0b3e2804549e1b9d6d599c7250f0a964a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpytorch/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/gpytorch/default.nix

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
new file mode 100644
index 000000000000..f914bc326ba9
--- /dev/null
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, linear_operator
+, scikit-learn
+, torch
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "gpytorch";
+  version = "1.10";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "cornellius-gp";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-KY3ItkVjBfIYMkZAmD56EBGR9YN/MRN7b2K3zrK6Qmk=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'find_version("gpytorch", "version.py")' \"$version\"
+  '';
+
+  propagatedBuildInputs = [
+    linear_operator
+    scikit-learn
+    torch
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+  pythonImportsCheck = [ "gpytorch" ];
+  disabledTests = [
+    # AssertionError on number of warnings emitted
+    "test_deprecated_methods"
+    # flaky numerical tests
+    "test_classification_error"
+    "test_matmul_matrix_broadcast"
+  ];
+
+  meta = with lib; {
+    description = "A highly efficient and modular implementation of Gaussian Processes, with GPU acceleration";
+    homepage = "https://gpytorch.ai";
+    license = licenses.mit;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e62258be3240..0ce85ba52563 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4197,6 +4197,8 @@ self: super: with self; {
 
   gpy = callPackage ../development/python-modules/gpy { };
 
+  gpytorch = callPackage ../development/python-modules/gpytorch { };
+
   gpt-2-simple = callPackage ../development/python-modules/gpt-2-simple { };
 
   gpyopt = callPackage ../development/python-modules/gpyopt { };
