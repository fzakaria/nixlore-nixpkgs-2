From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyramid-jinja2: rename from pyramid_jinja2
Date: Sun, 18 Sep 2022 10:22:30 +0000
Message-ID: <191777.patch.0deb0714564a@nixpkgs.nixlore.dev>
In-Reply-To: <191777@nixpkgs.nixlore.dev>
References: <191777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191777/commits/0deb0714564aff18af5873b1cca1d95edbcb249f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normalizes the package attribute according to PEP 0503.
---
 .../python-modules/cypherpunkpay/default.nix  |  4 +-
 .../python-modules/pyramid-jinja2/default.nix | 60 +++++++++++++++++++
 .../python-modules/pyramid_jinja2/default.nix | 60 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 64 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyramid-jinja2/default.nix
 delete mode 100644 pkgs/development/python-modules/pyramid_jinja2/default.nix

diff --git a/pkgs/development/python-modules/cypherpunkpay/default.nix b/pkgs/development/python-modules/cypherpunkpay/default.nix
index f52fbd02cacd..9bf5e8fcd85d 100644
--- a/pkgs/development/python-modules/cypherpunkpay/default.nix
+++ b/pkgs/development/python-modules/cypherpunkpay/default.nix
@@ -11,7 +11,7 @@
 , pypng
 , pyqrcode
 , pyramid
-, pyramid_jinja2
+, pyramid-jinja2
 , pysocks
 , pytestCheckHook
 , pythonOlder
@@ -60,7 +60,7 @@ buildPythonPackage rec {
     pypng
     pyqrcode
     pyramid
-    pyramid_jinja2
+    pyramid-jinja2
     pysocks
     requests
     tzlocal
diff --git a/pkgs/development/python-modules/pyramid-jinja2/default.nix b/pkgs/development/python-modules/pyramid-jinja2/default.nix
new file mode 100644
index 000000000000..d83b28e0a4f7
--- /dev/null
+++ b/pkgs/development/python-modules/pyramid-jinja2/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, webtest
+, markupsafe
+, jinja2
+, pytestCheckHook
+, zope_deprecation
+, pyramid
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "pyramid-jinja2";
+  version = "2.10";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "pyramid_jinja2";
+    inherit version;
+    hash = "sha256-8nEGnZ6ay6x622kSGQqEj2M49+V6+68+lSN/6DzI9NI=";
+  };
+
+  propagatedBuildInputs = [
+    markupsafe
+    jinja2
+    pyramid
+    zope_deprecation
+  ];
+
+  nativeCheckInputs = [
+    webtest
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace " --cov" ""
+  '';
+
+  pythonImportsCheck = [
+    "pyramid_jinja2"
+  ];
+
+  disabledTests = [
+    # AssertionError: Lists differ: ['pyramid_jinja2-2.10',...
+    "test_it_relative_to_package"
+    # AssertionError: False is not true
+    "test_options"
+  ];
+
+  meta = with lib; {
+    description = "Jinja2 template bindings for the Pyramid web framework";
+    homepage = "https://github.com/Pylons/pyramid_jinja2";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyramid_jinja2/default.nix b/pkgs/development/python-modules/pyramid_jinja2/default.nix
deleted file mode 100644
index d83b28e0a4f7..000000000000
--- a/pkgs/development/python-modules/pyramid_jinja2/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, webtest
-, markupsafe
-, jinja2
-, pytestCheckHook
-, zope_deprecation
-, pyramid
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "pyramid-jinja2";
-  version = "2.10";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    pname = "pyramid_jinja2";
-    inherit version;
-    hash = "sha256-8nEGnZ6ay6x622kSGQqEj2M49+V6+68+lSN/6DzI9NI=";
-  };
-
-  propagatedBuildInputs = [
-    markupsafe
-    jinja2
-    pyramid
-    zope_deprecation
-  ];
-
-  nativeCheckInputs = [
-    webtest
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace " --cov" ""
-  '';
-
-  pythonImportsCheck = [
-    "pyramid_jinja2"
-  ];
-
-  disabledTests = [
-    # AssertionError: Lists differ: ['pyramid_jinja2-2.10',...
-    "test_it_relative_to_package"
-    # AssertionError: False is not true
-    "test_options"
-  ];
-
-  meta = with lib; {
-    description = "Jinja2 template bindings for the Pyramid web framework";
-    homepage = "https://github.com/Pylons/pyramid_jinja2";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ domenkozar ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5e531b9544e7..095f2815413b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -216,6 +216,7 @@ mapAliases ({
   pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
   PyMVGLive = pymvglive; # added 2023-02-19
   pyramid_hawkauth = throw "pyramid_hawkauth has been removed because it is no longer maintained"; # added 2023-02-2
+  pyramid_jinja2 = pyramid-jinja2; # added 2023-06-06
   pyreadability = readability-lxml; # added 2022-05-24
   pyroute2-core = throw "pyroute2 migrated back to a single package scheme in version 0.7.1"; # added 2022-07-16
   pyroute2-ethtool = throw "pyroute2 migrated back to a single package scheme in version 0.7.1"; # added 2022-07-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47bee0bd76a6..10eebb2cca1c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9202,7 +9202,7 @@ self: super: with self; {
 
   pyramid_exclog = callPackage ../development/python-modules/pyramid_exclog { };
 
-  pyramid_jinja2 = callPackage ../development/python-modules/pyramid_jinja2 { };
+  pyramid-jinja2 = callPackage ../development/python-modules/pyramid-jinja2 { };
 
   pyramid_mako = callPackage ../development/python-modules/pyramid_mako { };
 
