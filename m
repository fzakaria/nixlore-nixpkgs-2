From: "Maksym Balatsko" <maksym.balatsko-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.h5io: init at 0.1.9
Date: Sun, 01 Oct 2023 15:00:16 +0000
Message-ID: <258422.patch.0ba486ccbd80@nixpkgs.nixlore.dev>
In-Reply-To: <258422@nixpkgs.nixlore.dev>
References: <258422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258422/commits/0ba486ccbd809e60c2b1ea193f50452f9269971e
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/h5io/default.nix           | 46 +++++++++++++++++++
 .../h5io/disable-pytest-cov.patch             | 11 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/h5io/default.nix
 create mode 100644 pkgs/development/python-modules/h5io/disable-pytest-cov.patch

diff --git a/pkgs/development/python-modules/h5io/default.nix b/pkgs/development/python-modules/h5io/default.nix
new file mode 100644
index 000000000000..93d4fd88123c
--- /dev/null
+++ b/pkgs/development/python-modules/h5io/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, numpy
+, h5py
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "h5io";
+  version = "0.1.9";
+  format = "setuptools";
+
+  disable = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "h5io";
+    repo = "h5io";
+    rev = "h5io-${version}";
+    hash = "sha256-ZavcTg2DrapIbT/2NaOEfnwxJd2J5wWsgbxPDJAL+WU=";
+  };
+
+  patches = [
+    ./disable-pytest-cov.patch
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    h5py
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "h5io" ];
+
+  meta = with lib; {
+    description = "Read and write simple Python objects using HDF5";
+    homepage = "https://github.com/h5io/h5io";
+    changelog = "https://github.com/h5io/h5io/releases/tag/${src.rev}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mbalatsko ];
+  };
+}
diff --git a/pkgs/development/python-modules/h5io/disable-pytest-cov.patch b/pkgs/development/python-modules/h5io/disable-pytest-cov.patch
new file mode 100644
index 000000000000..ba79937f2f9b
--- /dev/null
+++ b/pkgs/development/python-modules/h5io/disable-pytest-cov.patch
@@ -0,0 +1,11 @@
+diff --git a/setup.cfg b/setup.cfg
+index 3280c08..24b71a4 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -1,5 +1,4 @@
+-[tool:pytest]
+-addopts = --showlocals --durations=20 --doctest-modules -rs --cov-report= --doctest-ignore-import-errors --cov=h5io
++
+ 
+ [flake8]
+ exclude = __init__.py,*externals*,constants.py
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 565697d308fb..828966049b94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4807,6 +4807,8 @@ self: super: with self; {
     inherit (pkgs) h3;
   };
 
+  h5io = callPackage ../development/python-modules/h5io { };
+
   h5netcdf = callPackage ../development/python-modules/h5netcdf { };
 
   h5py = callPackage ../development/python-modules/h5py { };
