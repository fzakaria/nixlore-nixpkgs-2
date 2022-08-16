From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jsonschema: 4.9.1 -> 4.13.0
Date: Tue, 16 Aug 2022 12:06:27 +0000
Message-ID: <186947.patch.1609e4a63e26@nixpkgs.nixlore.dev>
In-Reply-To: <186947@nixpkgs.nixlore.dev>
References: <186947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186947/commits/1609e4a63e268f5e4e33fee1b6a3c7687d331bb6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonschema/default.nix     |  8 +++--
 .../jsonschema/remove-fancy-pypi-readme.patch | 33 +++++++++++++++++++
 2 files changed, 39 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/jsonschema/remove-fancy-pypi-readme.patch

diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
index cde909e79b83..2ccbacbf61c8 100644
--- a/pkgs/development/python-modules/jsonschema/default.nix
+++ b/pkgs/development/python-modules/jsonschema/default.nix
@@ -14,16 +14,20 @@
 
 buildPythonPackage rec {
   pname = "jsonschema";
-  version = "4.9.1";
+  version = "4.13.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-QIxMjtDe3jsmj3pEF4T3QgY4CwT5PrLVN8e++z3zCZ8=";
+    sha256 = "sha256-N3ZRLfT1P3Tm4o/jVxe1siPBdWh1SGmEoxvJFl5/ySA=";
   };
 
+  patches = [
+    ./remove-fancy-pypi-readme.patch
+  ];
+
   postPatch = ''
     patchShebangs json/bin/jsonschema_suite
   '';
diff --git a/pkgs/development/python-modules/jsonschema/remove-fancy-pypi-readme.patch b/pkgs/development/python-modules/jsonschema/remove-fancy-pypi-readme.patch
new file mode 100644
index 000000000000..7124e5a6263b
--- /dev/null
+++ b/pkgs/development/python-modules/jsonschema/remove-fancy-pypi-readme.patch
@@ -0,0 +1,33 @@
+--- a/pyproject.toml	2022-08-21 05:04:18.443484836 +0200
++++ b/pyproject.toml	2022-08-21 05:04:50.789353514 +0200
+@@ -76,30 +76,6 @@
+ Changelog = "https://github.com/python-jsonschema/jsonschema/blob/main/CHANGELOG.rst"
+ Source = "https://github.com/python-jsonschema/jsonschema"
+ 
+-[tool.hatch.metadata.hooks.fancy-pypi-readme]
+-content-type = "text/x-rst"
+-
+-[[tool.hatch.metadata.hooks.fancy-pypi-readme.fragments]]
+-path = "README.rst"
+-end-before = ".. start cut from PyPI"
+-
+-[[tool.hatch.metadata.hooks.fancy-pypi-readme.fragments]]
+-path = "README.rst"
+-start-after = ".. end cut from PyPI\n\n\n"
+-
+-[[tool.hatch.metadata.hooks.fancy-pypi-readme.fragments]]
+-text = """
+-
+-
+-Release Information
+--------------------
+-
+-"""
+-
+-[[tool.hatch.metadata.hooks.fancy-pypi-readme.fragments]]
+-path = "CHANGELOG.rst"
+-pattern = "(^v.+?)\nv"
+-
+ [tool.isort]
+ from_first = true
+ include_trailing_comma = true
