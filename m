From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.hatch-fancy-pypi-readme: init at 22.3.0
Date: Thu, 01 Sep 2022 14:58:36 +0000
Message-ID: <189283.patch.d794db6803a0@nixpkgs.nixlore.dev>
In-Reply-To: <189283@nixpkgs.nixlore.dev>
References: <189283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189283/commits/d794db6803a08b92b90b5e00de80289940782743
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is depended upon by the newest python310Packages.jsonschema.

(cherry picked from commit b0beaa821ed622df8783f01ce0f15fdc0a779931)
---
 .../hatch-fancy-pypi-readme/default.nix       | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix

diff --git a/pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix b/pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix
new file mode 100644
index 000000000000..c34c8ba84b15
--- /dev/null
+++ b/pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, pythonOlder
+, build
+, hatchling
+}:
+
+buildPythonPackage rec {
+  pname = "hatch-fancy-pypi-readme";
+  version = "22.3.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "hatch_fancy_pypi_readme";
+    inherit version;
+    hash = "sha256-fUZR+PB4JZMckoc8tRE3IUqTi623p1m4XB2Vv3T4bvo=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  propagatedBuildInputs = [
+    hatchling
+  ];
+
+  checkInputs = [
+    build
+    pytestCheckHook
+  ];
+
+  # Requires network connection
+  disabledTests = [
+    "test_build"  # Requires internet
+    "test_invalid_config"
+  ];
+
+  pythonImportsCheck = [
+    "hatch_fancy_pypi_readme"
+  ];
+
+  meta = with lib; {
+    description = "Fancy PyPI READMEs with Hatch";
+    homepage = "https://github.com/hynek/hatch-fancy-pypi-readme";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa9d6db1564f..de0a92c240d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3833,6 +3833,8 @@ in {
 
   hatchling = callPackage ../development/python-modules/hatchling { };
 
+  hatch-fancy-pypi-readme = callPackage ../development/python-modules/hatch-fancy-pypi-readme { };
+
   hatch-vcs = callPackage ../development/python-modules/hatch-vcs { };
 
   haversine = callPackage ../development/python-modules/haversine { };
