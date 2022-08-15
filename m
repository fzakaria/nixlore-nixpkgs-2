From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python310Packages.nengo: Enable more tests
Date: Mon, 15 Aug 2022 15:57:56 +0000
Message-ID: <186807.patch.e7432318967f@nixpkgs.nixlore.dev>
In-Reply-To: <186807@nixpkgs.nixlore.dev>
References: <186807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186807/commits/e7432318967f5da3e17a63426af11a8dad1f5584
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nengo/default.nix          | 26 +++++++++----
 .../python-modules/pytest-plt/default.nix     | 38 +++++++++++++++++++
 2 files changed, 56 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/python-modules/pytest-plt/default.nix

diff --git a/pkgs/development/python-modules/nengo/default.nix b/pkgs/development/python-modules/nengo/default.nix
index c422278c830c..7164ba62cac5 100644
--- a/pkgs/development/python-modules/nengo/default.nix
+++ b/pkgs/development/python-modules/nengo/default.nix
@@ -1,7 +1,14 @@
-{ lib, fetchFromGitHub, buildPythonPackage
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
 , numpy
 , scipySupport ? false, scipy
 , scikitSupport ? false, scikit-learn
+, pytestCheckHook
+, pytest-allclose
+, matplotlib
+, pytest-plt
+, pytest-rng
 }:
 
 buildPythonPackage rec {
@@ -15,15 +22,18 @@ buildPythonPackage rec {
     sha256 = "12lz8lzirxvwnpa74k9k48c64gs6gi092928rh97siya3i6gjs6i";
   };
 
-  propagatedBuildInputs = [ numpy ]
-    ++ lib.optionals scipySupport [ scipy ]
+  propagatedBuildInputs = [
+    matplotlib
+    numpy
+  ] ++ lib.optionals scipySupport [ scipy ]
     ++ lib.optionals scikitSupport [ scikit-learn ];
 
-  # checks req missing:
-  #   pytest-allclose
-  #   pytest-plt
-  #   pytest-rng
-  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+    pytest-allclose
+    pytest-plt
+    pytest-rng
+  ];
 
   pythonImportsCheck = [ "nengo" ];
 
diff --git a/pkgs/development/python-modules/pytest-plt/default.nix b/pkgs/development/python-modules/pytest-plt/default.nix
new file mode 100644
index 000000000000..7f3cffd2ae3c
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-plt/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, matplotlib
+, pytest
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-plt";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IkTNlierFXIG9WSVUfVoirfQ6z7JOYlCaa5NhnBSuxc=";
+  };
+
+  buildInputs = [
+    matplotlib
+    pytest
+  ];
+
+  propagatedBuiltInputs = [
+    matplotlib
+    pytest
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pytest_plt" ];
+
+  meta = with lib; {
+    description = "Fixtures for quickly making Matplotlib plots in tests";
+    homepage = "https://www.nengo.ai/pytest-plt";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
