From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonPackages.check-python-versions: init 0.18.1
Date: Thu, 02 Sep 2021 18:31:14 +0000
Message-ID: <136491.patch.40df9e6cde18@nixpkgs.nixlore.dev>
In-Reply-To: <136491@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491/commits/40df9e6cde18ad2f4bca0bde88510059ec8cbf75
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../check-python-versions/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/check-python-versions/default.nix

diff --git a/pkgs/development/python-modules/check-python-versions/default.nix b/pkgs/development/python-modules/check-python-versions/default.nix
new file mode 100644
index 000000000000..f9bb8f6f37a8
--- /dev/null
+++ b/pkgs/development/python-modules/check-python-versions/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonPackage, fetchPypi
+, pyyaml
+, coverage, flake8, mypy, types-pyyaml, isort, check-manifest, check-python-versions
+}:
+
+buildPythonPackage rec {
+  pname = "check-python-versions";
+  version = "0.18.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6cc06a5ccc0b9efd8e3c9cbce0b3d6bf4aed3b78f22b9c66f90c4774008c04bf";
+  };
+
+  propagatedBuildInputs = [
+    pyyaml
+  ];
+
+  checkInputs = [
+    coverage
+    flake8
+    mypy
+    types-pyyaml
+    isort
+    check-manifest
+    (check-python-versions.overridePythonAttrs (oldAttrs: rec { doCheck = false; }))
+  ];
+
+  meta = with lib; {
+    description = "Check that supported Python versions in a setup.py match tox.ini, .travis.yml and a bunch of other files";
+    downloadPage = "https://pypi.org/project/check-python-versions/";
+    homepage = "https://github.com/mgedmin/check-python-versions/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 912d2c5821c3..3a12aaf3dc83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1427,6 +1427,8 @@ in {
 
   check-manifest = callPackage ../development/python-modules/check-manifest { };
 
+  check-python-versions = callPackage ../development/python-modules/check-python-versions { };
+
   cheetah3 = callPackage ../development/python-modules/cheetah3 { };
 
   cheroot = callPackage ../development/python-modules/cheroot { };
