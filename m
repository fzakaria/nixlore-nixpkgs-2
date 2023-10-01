From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pytest-harvest: init at 1.10.4
Date: Sun, 01 Oct 2023 15:00:17 +0000
Message-ID: <258422.patch.1f50f7954015@nixpkgs.nixlore.dev>
In-Reply-To: <258422@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422/commits/1f50f7954015cec934ddc04ef58b82993697719d
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-harvest/default.nix | 72 +++++++++++++++++++
 .../pytest-harvest/fix-setup-py.patch         | 31 ++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-harvest/default.nix
 create mode 100644 pkgs/development/python-modules/pytest-harvest/fix-setup-py.patch

diff --git a/pkgs/development/python-modules/pytest-harvest/default.nix b/pkgs/development/python-modules/pytest-harvest/default.nix
new file mode 100644
index 000000000000..c99f0c150120
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-harvest/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools-scm
+, pytest-runner
+, pytest
+, decopatch
+, makefun
+, six
+, pytestCheckHook
+, numpy
+, pandas
+, tabulate
+, pytest-cases
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-harvest";
+  version = "1.10.4";
+  format = "setuptools";
+
+  disable = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "smarie";
+    repo = "python-pytest-harvest";
+    rev = version;
+    hash = "sha256-ebzE63d7zt9G9HgbLHaE/USZZpUd3y3vd0kNdT/wWw0=";
+  };
+
+  patches = [
+    ./fix-setup-py.patch
+  ];
+
+  # create file, that is created by setuptools_scm
+  # we disable this file creation as it touches internet
+  postPatch = ''
+    echo "version = '${version}'" > pytest_harvest/_version.py
+  '';
+
+  buildInputs = [ pytest ];
+
+  nativeBuildInputs = [
+    setuptools-scm
+    pytest-runner
+  ];
+
+  propagatedBuildInputs = [
+    decopatch
+    makefun
+    six
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+    pandas
+    tabulate
+    pytest-cases
+  ];
+
+  pythonImportsCheck = [ "pytest_harvest" ];
+
+  meta = with lib; {
+    description = "Store data created during your `pytest` tests execution, and retrieve it at the end of the session, e.g. for applicative benchmarking purposes";
+    homepage = "https://github.com/smarie/python-pytest-harvest";
+    changelog = "https://github.com/smarie/python-pytest-harvest/releases/tag/${src.rev}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mbalatsko ];
+  };
+}
diff --git a/pkgs/development/python-modules/pytest-harvest/fix-setup-py.patch b/pkgs/development/python-modules/pytest-harvest/fix-setup-py.patch
new file mode 100644
index 000000000000..3ba000209c7b
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-harvest/fix-setup-py.patch
@@ -0,0 +1,31 @@
+diff --git a/setup.py b/setup.py
+index 7ca6821..e0d270e 100644
+--- a/setup.py
++++ b/setup.py
+@@ -14,25 +14,4 @@ See also:
+ """
+ from setuptools import setup
+ 
+-
+-# (1) check required versions (from https://medium.com/@daveshawley/safely-using-setup-cfg-for-metadata-1babbe54c108)
+-import pkg_resources
+-
+-pkg_resources.require("setuptools>=39.2")
+-pkg_resources.require("setuptools_scm")
+-
+-
+-# (2) Generate download url using git version
+-from setuptools_scm import get_version  # noqa: E402
+-
+-URL = "https://github.com/smarie/python-pytest-harvest"
+-DOWNLOAD_URL = URL + "/tarball/" + get_version()
+-
+-
+-# (3) Call setup() with as little args as possible
+-setup(
+-    download_url=DOWNLOAD_URL,
+-    use_scm_version={
+-        "write_to": "pytest_harvest/_version.py"
+-    },  # we can't put `use_scm_version` in setup.cfg yet unfortunately
+-)
++setup()
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 828966049b94..47f926927284 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10335,6 +10335,8 @@ self: super: with self; {
 
   pytest-grpc = callPackage ../development/python-modules/pytest-grpc { };
 
+  pytest-harvest = callPackage ../development/python-modules/pytest-harvest { };
+
   pytest-helpers-namespace = callPackage ../development/python-modules/pytest-helpers-namespace { };
 
   pytest-html = callPackage ../development/python-modules/pytest-html { };
