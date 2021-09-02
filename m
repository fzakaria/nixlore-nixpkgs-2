From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pythonPackages.coverage-python-version: init 0.2.0
Date: Thu, 02 Sep 2021 18:31:15 +0000
Message-ID: <136491.patch.48dfd933d806@nixpkgs.nixlore.dev>
In-Reply-To: <136491@nixpkgs.nixlore.dev>
References: <136491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136491/commits/48dfd933d8068496714a7ad45631b758d38117de
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coverage-python-version/default.nix       | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/coverage-python-version/default.nix

diff --git a/pkgs/development/python-modules/coverage-python-version/default.nix b/pkgs/development/python-modules/coverage-python-version/default.nix
new file mode 100644
index 000000000000..80e1dad7d772
--- /dev/null
+++ b/pkgs/development/python-modules/coverage-python-version/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonPackage, fetchzip
+, setuptools, pytest, twine, wheel, coverage
+}:
+
+buildPythonPackage rec {
+  pname = "coverage-python-version";
+  version = "0.2.0";
+
+  src = fetchzip {
+    url = "https://github.com/jayclassless/coverage_python_version/archive/refs/tags/${version}.zip";
+    sha256 = "0ip13n75qxjqy3v9nsmw3xg62nxbgwf435pavvmkk7cgwgqjscss";
+  };
+
+  propagatedBuildInputs = [
+    # from pyproject.toml
+    setuptools
+    # from requirements.txt
+    pytest
+    twine
+    wheel
+    # from setup.py
+    coverage
+  ];
+
+  meta = with lib; {
+    description = "A coverage.py plugin to facilitate exclusions based on Python version ";
+    downloadPage = "https://pypi.org/project/coverage-python-version/";
+    homepage = "https://github.com/jayclassless/coverage_python_version";
+    license = licenses.mit;
+    maintainers = with maintainers; [ superherointj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a12aaf3dc83..a603570ad5a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1683,6 +1683,8 @@ in {
 
   coverage = callPackage ../development/python-modules/coverage { };
 
+  coverage-python-version = callPackage ../development/python-modules/coverage-python-version { };
+
   coveralls = callPackage ../development/python-modules/coveralls { };
 
   cozy = callPackage ../development/python-modules/cozy { };
