From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python310Packages.scikit-fem: init at 7.0.1
Date: Mon, 15 Aug 2022 08:31:34 +0000
Message-ID: <186765.patch.a20d9b838d2d@nixpkgs.nixlore.dev>
In-Reply-To: <186765@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765/commits/a20d9b838d2d043b0026cd32296f71fb11ba8cce
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-fem/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-fem/default.nix

diff --git a/pkgs/development/python-modules/scikit-fem/default.nix b/pkgs/development/python-modules/scikit-fem/default.nix
new file mode 100644
index 000000000000..774188db3b07
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-fem/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, numpy
+, scipy
+, pytestCheckHook
+, matplotlib
+, meshio
+, pyamg
+, autograd
+}:
+
+buildPythonPackage rec {
+  pname = "scikit-fem";
+  version = "7.0.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "kinnala";
+    repo = "scikit-fem";
+    rev = version;
+    sha256 = "sha256-FxTZMkPM1nWstsPBKzmxo8cbQ3e/nUmmrSxrGTJGU2c=";
+  };
+
+  propagatedBuildInputs = [
+    autograd
+    matplotlib
+    meshio
+    numpy
+    pyamg
+    scipy
+  ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "skfem" ];
+
+  meta = with lib; {
+    description = "Simple finite element assemblers";
+    homepage = "https://github.com/kinnala/scikit-fem";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9b6962fbf8a..4e43a09fdc0a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9696,6 +9696,8 @@ in {
 
   scikit-build = callPackage ../development/python-modules/scikit-build { };
 
+  scikit-fem = callPackage ../development/python-modules/scikit-fem { };
+
   scikit-fmm = callPackage ../development/python-modules/scikit-fmm { };
 
   scikit-fuzzy = callPackage ../development/python-modules/scikit-fuzzy { };
