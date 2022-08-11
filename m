From: "Mark Kohler" <mark.kohler@proteinsimple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.future-stubs: init at 0.18.0.0
Date: Thu, 11 Aug 2022 17:49:50 +0000
Message-ID: <186135.patch.2a88a30a57fe@nixpkgs.nixlore.dev>
In-Reply-To: <186135@nixpkgs.nixlore.dev>
References: <186135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186135/commits/2a88a30a57feff8d24a119b558caa879347c4578
X-GitHub-Login: mkohler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

future-stubs packages the type information for the future library [
https://python-future.org/ ]. It doesn't have any executable code. It
just has stubs that are used by mypy for type checking.
---
 .../future-stubs/001-fix-setup-files.patch    | 24 +++++++++++++++++
 .../future-stubs/002-add-py.typed-files.patch | 16 +++++++++++
 .../python-modules/future-stubs/default.nix   | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/future-stubs/001-fix-setup-files.patch
 create mode 100644 pkgs/development/python-modules/future-stubs/002-add-py.typed-files.patch
 create mode 100644 pkgs/development/python-modules/future-stubs/default.nix

diff --git a/pkgs/development/python-modules/future-stubs/001-fix-setup-files.patch b/pkgs/development/python-modules/future-stubs/001-fix-setup-files.patch
new file mode 100644
index 000000000000..0e19a8a5a04d
--- /dev/null
+++ b/pkgs/development/python-modules/future-stubs/001-fix-setup-files.patch
@@ -0,0 +1,24 @@
+diff --git a/setup.cfg b/setup.cfg
+index 2784708..adf5ed7 100644
+--- a/setup.cfg
++++ b/setup.cfg
+@@ -1,6 +1,3 @@
+-[metadata]
+-license_file = LICENSE.txt
+-
+ [bdist_wheel]
+ universal = 1
+
+diff --git a/setup.py b/setup.py
+index 451ecc5..8164f01 100644
+--- a/setup.py
++++ b/setup.py
+@@ -41,7 +41,7 @@ setup(name=NAME,
+       keywords=KEYWORDS,
+       package_dir={'': 'src'},
+       packages=PACKAGES,
+-      install_requires=['python-future>=0.16.0'],
++      install_requires=['future>=0.16.0'],
+       include_package_data=True,
+       python_requires=">=2.6, !=3.0.*, !=3.1.*, !=3.2.*",
+       classifiers=CLASSIFIERS,
diff --git a/pkgs/development/python-modules/future-stubs/002-add-py.typed-files.patch b/pkgs/development/python-modules/future-stubs/002-add-py.typed-files.patch
new file mode 100644
index 000000000000..16ee41dba92a
--- /dev/null
+++ b/pkgs/development/python-modules/future-stubs/002-add-py.typed-files.patch
@@ -0,0 +1,16 @@
+diff --git a/MANIFEST.in b/MANIFEST.in
+index 46551ba..cc5b512 100644
+--- a/MANIFEST.in
++++ b/MANIFEST.in
+@@ -3,3 +3,5 @@ prune tests
+ prune stubs
+ recursive-exclude src *.py
+ recursive-include src *.pyi
++include src/future/py.typed
++include src/past/py.typed
+diff --git a/src/future/py.typed b/src/future/py.typed
+new file mode 100644
+index 0000000..e69de29
+diff --git a/src/past/py.typed b/src/past/py.typed
+new file mode 100644
+index 0000000..e69de29
diff --git a/pkgs/development/python-modules/future-stubs/default.nix b/pkgs/development/python-modules/future-stubs/default.nix
new file mode 100644
index 000000000000..76b1bc7c5e6c
--- /dev/null
+++ b/pkgs/development/python-modules/future-stubs/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonPackage, fetchPypi, future }:
+
+buildPythonPackage rec {
+  pname = "future-stubs";
+  version = "0.18.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ae42148268d32d25643bd0f985d528924d17c2830b49a13a5b289e22878ca000";
+  };
+
+  propagatedBuildInputs = [ future ];
+
+  # As packaged in pypi, the future-stubs library had several minor but fatal
+  # packaging problems. These patches fix the problems:
+  # - setup.cfg references a LICENSE.txt file that doesn't exist.
+  # - setup.py install_requires "python-future" instead of "future"
+  # - The package is missing the `py.typed` files that mypy requires.
+  patches = [ ./001-fix-setup-files.patch ./002-add-py.typed-files.patch ];
+
+  meta = with lib; {
+    description = "PEP 561 stubs for python-future";
+    homepage = "https://python-future.org";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mkohler ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f94580e2664..dea48fcdcfbc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3446,6 +3446,8 @@ in {
 
   future-fstrings = callPackage ../development/python-modules/future-fstrings { };
 
+  future-stubs = callPackage ../development/python-modules/future-stubs { };
+
   future-typing = callPackage ../development/python-modules/future-typing { };
 
   fuzzyfinder = callPackage ../development/python-modules/fuzzyfinder { };
