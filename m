From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python310Packages.simplesoap: init at 1.16.2
Date: Tue, 16 Aug 2022 08:45:49 +0000
Message-ID: <186915.patch.70e96d725dff@nixpkgs.nixlore.dev>
In-Reply-To: <186915@nixpkgs.nixlore.dev>
References: <186915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186915/commits/70e96d725dff2a6088d07b950b2643106e3199f0
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysimplesoap/default.nix   | 25 ++++++++++++++++
 .../python-debianbts/default.nix              | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysimplesoap/default.nix
 create mode 100644 pkgs/development/python-modules/python-debianbts/default.nix

diff --git a/pkgs/development/python-modules/pysimplesoap/default.nix b/pkgs/development/python-modules/pysimplesoap/default.nix
new file mode 100644
index 000000000000..9d136dbc32c5
--- /dev/null
+++ b/pkgs/development/python-modules/pysimplesoap/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchPypi, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "pysimplesoap";
+  version = "1.16.2";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "PySimpleSOAP";
+    sha256 = "sha256-sbv00NCt/5tlIZfWGqG3ZzGtYYhJ4n0o/lyyUJFtZ+E=";
+  };
+
+  # Tests fail with Python3
+  # https://github.com/pysimplesoap/pysimplesoap/issues/107
+  doCheck = false;
+
+  pythonImportsCheck = [ "pysimplesoap" ];
+
+  meta = with lib; {
+    description = "Python simple and lightweight SOAP Library";
+    homepage = "https://github.com/pysimplesoap/pysimplesoap";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-debianbts/default.nix b/pkgs/development/python-modules/python-debianbts/default.nix
new file mode 100644
index 000000000000..572c8c005ffc
--- /dev/null
+++ b/pkgs/development/python-modules/python-debianbts/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pytestCheckHook
+, pysimplesoap
+}:
+
+buildPythonPackage rec {
+  pname = "python-debianbts";
+  version = "3.2.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-SS2xxiaio25zz9NcrLiRPHNHEiFLBoTV8q3Fy67YYUk=";
+  };
+
+  propagatedBuildInputs = [ pysimplesoap ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "debianbts" ];
+
+  meta = with lib; {
+    description = "Python interface to Debian's Bug Tracking System";
+    homepage = "https://github.com/venthur/python-debianbts";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 59c7dafa9823..babac819e633 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8297,6 +8297,8 @@ in {
 
   pysimplegui = callPackage ../development/python-modules/pysimplegui { };
 
+  pysimplesoap = callPackage ../development/python-modules/pysimplesoap { };
+
   pysingleton = callPackage ../development/python-modules/pysingleton { };
 
   pyslurm = callPackage ../development/python-modules/pyslurm {
