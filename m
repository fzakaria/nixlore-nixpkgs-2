From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.formulaic: init at 0.5.2
Date: Tue, 07 Feb 2023 16:39:03 +0000
Message-ID: <215155.patch.77517e108168@nixpkgs.nixlore.dev>
In-Reply-To: <215155@nixpkgs.nixlore.dev>
References: <215155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215155/commits/77517e1081688aadff5201946abbd7cdd4a170c6
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/formulaic/default.nix      | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/formulaic/default.nix

diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
new file mode 100644
index 000000000000..a6d8bfa06dc0
--- /dev/null
+++ b/pkgs/development/python-modules/formulaic/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, hatchling
+, hatch-vcs
+, astor
+, interface-meta
+, numpy
+, pandas
+, pyarrow
+, scipy
+, sympy
+, typing-extensions
+, wrapt
+}:
+
+buildPythonPackage rec {
+  pname = "formulaic";
+  version = "0.5.2";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "matthewwardrop";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sIvHTuUS/nkcDjRgZCoEOY2negIOsarzH0PeXJsavWc=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace 'dynamic = ["version"]' 'version = "${version}"'
+  '';
+
+  nativeBuildInputs = [ hatchling hatch-vcs ];
+  propagatedBuildInputs = [
+    astor
+    interface-meta
+    numpy
+    pandas
+    scipy
+    typing-extensions
+    wrapt
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook pyarrow sympy ];
+  # AssertionError: approx() is not supported in a boolean context:
+  disabledTests = [ "test_basic" "test_degree" ];
+
+  pythonImportsCheck = [
+    "formulaic"
+  ];
+
+  meta = with lib; {
+    description = "High-performance implementation of Wilkinson formulas";
+    homepage = "https://github.com/matthewwardrop/formulaic";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80aae16972c1..5e348300e1fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3595,6 +3595,8 @@ self: super: with self; {
 
   FormEncode = callPackage ../development/python-modules/FormEncode { };
 
+  formulaic = callPackage ../development/python-modules/formulaic { };
+
   foundationdb51 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb51; };
   foundationdb52 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb52; };
   foundationdb60 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb60; };
