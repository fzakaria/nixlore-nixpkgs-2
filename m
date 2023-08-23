From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.pyramid-chameleon: rename from pyramid_chameleon
Date: Wed, 23 Aug 2023 15:25:15 +0000
Message-ID: <250999.patch.4400a7645949@nixpkgs.nixlore.dev>
In-Reply-To: <250999@nixpkgs.nixlore.dev>
References: <250999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250999/commits/4400a764594949a786a7d990e0f4a72db9756525
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyramid-chameleon/default.nix             | 55 +++++++++++++++++++
 .../test-renderers-pyramid-import.patch       | 11 ++++
 .../pyramid_chameleon/default.nix             | 55 -------------------
 .../test-renderers-pyramid-import.patch       | 11 ----
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 68 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyramid-chameleon/default.nix
 create mode 100644 pkgs/development/python-modules/pyramid-chameleon/test-renderers-pyramid-import.patch
 delete mode 100644 pkgs/development/python-modules/pyramid_chameleon/default.nix
 delete mode 100644 pkgs/development/python-modules/pyramid_chameleon/test-renderers-pyramid-import.patch

diff --git a/pkgs/development/python-modules/pyramid-chameleon/default.nix b/pkgs/development/python-modules/pyramid-chameleon/default.nix
new file mode 100644
index 0000000000000..69862bdfe5543
--- /dev/null
+++ b/pkgs/development/python-modules/pyramid-chameleon/default.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, lib
+, buildPythonPackage
+, chameleon
+, fetchpatch
+, fetchPypi
+, pyramid
+, pytestCheckHook
+, setuptools
+, zope_interface
+}:
+
+buildPythonPackage rec {
+  pname = "pyramid-chameleon";
+  version = "0.3";
+
+  src = fetchPypi {
+    pname = "pyramid_chameleon";
+    inherit version;
+    hash = "sha256-0XZ5KlDrAV14ZbRL2bJKe9BIn6mlzrvRe54FBIzvkBc=";
+  };
+
+  patches = [
+    # https://github.com/Pylons/pyramid_chameleon/pull/25
+    ./test-renderers-pyramid-import.patch
+    # Compatibility with pyramid 2, https://github.com/Pylons/pyramid_chameleon/pull/34
+    (fetchpatch {
+      name = "support-later-limiter.patch";
+      url = "https://github.com/Pylons/pyramid_chameleon/commit/36348bf4c01f52c3461e7ba4d20b1edfc54dba50.patch";
+      hash = "sha256-cPS7JhcS8nkBS1T0OdZke25jvWHT0qkPFjyPUDKHBGU=";
+    })
+  ];
+
+  propagatedBuildInputs = [
+    chameleon
+    pyramid
+    setuptools
+    zope_interface
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pyramid_chameleon"
+  ];
+
+  meta = with lib; {
+    description = "Chameleon template compiler for pyramid";
+    homepage = "https://github.com/Pylons/pyramid_chameleon";
+    license = licenses.bsd0;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyramid-chameleon/test-renderers-pyramid-import.patch b/pkgs/development/python-modules/pyramid-chameleon/test-renderers-pyramid-import.patch
new file mode 100644
index 0000000000000..635ed3510fc79
--- /dev/null
+++ b/pkgs/development/python-modules/pyramid-chameleon/test-renderers-pyramid-import.patch
@@ -0,0 +1,11 @@
+--- a/pyramid_chameleon/tests/test_renderers.py
++++ b/pyramid_chameleon/tests/test_renderers.py
+@@ -258,7 +258,7 @@ class TestChameleonRendererLookup(unittest.TestCase):
+         self.assertRaises(ValueError, lookup.__call__, info)
+ 
+     def test___call__spec_alreadyregistered(self):
+-        from pyramid import tests
++        from pyramid_chameleon import tests
+         module_name = tests.__name__
+         relpath = 'test_renderers.py'
+         spec = '%s:%s' % (module_name, relpath)
diff --git a/pkgs/development/python-modules/pyramid_chameleon/default.nix b/pkgs/development/python-modules/pyramid_chameleon/default.nix
deleted file mode 100644
index 69862bdfe5543..0000000000000
--- a/pkgs/development/python-modules/pyramid_chameleon/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ stdenv
-, lib
-, buildPythonPackage
-, chameleon
-, fetchpatch
-, fetchPypi
-, pyramid
-, pytestCheckHook
-, setuptools
-, zope_interface
-}:
-
-buildPythonPackage rec {
-  pname = "pyramid-chameleon";
-  version = "0.3";
-
-  src = fetchPypi {
-    pname = "pyramid_chameleon";
-    inherit version;
-    hash = "sha256-0XZ5KlDrAV14ZbRL2bJKe9BIn6mlzrvRe54FBIzvkBc=";
-  };
-
-  patches = [
-    # https://github.com/Pylons/pyramid_chameleon/pull/25
-    ./test-renderers-pyramid-import.patch
-    # Compatibility with pyramid 2, https://github.com/Pylons/pyramid_chameleon/pull/34
-    (fetchpatch {
-      name = "support-later-limiter.patch";
-      url = "https://github.com/Pylons/pyramid_chameleon/commit/36348bf4c01f52c3461e7ba4d20b1edfc54dba50.patch";
-      hash = "sha256-cPS7JhcS8nkBS1T0OdZke25jvWHT0qkPFjyPUDKHBGU=";
-    })
-  ];
-
-  propagatedBuildInputs = [
-    chameleon
-    pyramid
-    setuptools
-    zope_interface
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "pyramid_chameleon"
-  ];
-
-  meta = with lib; {
-    description = "Chameleon template compiler for pyramid";
-    homepage = "https://github.com/Pylons/pyramid_chameleon";
-    license = licenses.bsd0;
-    maintainers = with maintainers; [ domenkozar ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyramid_chameleon/test-renderers-pyramid-import.patch b/pkgs/development/python-modules/pyramid_chameleon/test-renderers-pyramid-import.patch
deleted file mode 100644
index 635ed3510fc79..0000000000000
--- a/pkgs/development/python-modules/pyramid_chameleon/test-renderers-pyramid-import.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/pyramid_chameleon/tests/test_renderers.py
-+++ b/pyramid_chameleon/tests/test_renderers.py
-@@ -258,7 +258,7 @@ class TestChameleonRendererLookup(unittest.TestCase):
-         self.assertRaises(ValueError, lookup.__call__, info)
- 
-     def test___call__spec_alreadyregistered(self):
--        from pyramid import tests
-+        from pyramid_chameleon import tests
-         module_name = tests.__name__
-         relpath = 'test_renderers.py'
-         spec = '%s:%s' % (module_name, relpath)
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 718ef80d09cea..ac55232dec383 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -279,6 +279,7 @@ mapAliases ({
   PyMVGLive = pymvglive; # added 2023-02-19
   pyqt4 = throw "pyqt4 has been removed, because it depended on the long EOL qt4"; # added 2022-06-09
   pyramid_beaker = pyramid-beaker; # added 2023-08-23
+  pyramid_chameleon = pyramid-chameleon; # added 2023-08-23
   pyramid_hawkauth = throw "pyramid_hawkauth has been removed because it is no longer maintained"; # added 2023-02-2
   pyramid_jinja2 = pyramid-jinja2; # added 2023-06-06
   pyreadability = readability-lxml; # added 2022-05-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d166e607ddaed..e199a3d4873cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10682,7 +10682,7 @@ self: super: with self; {
 
   pyramid = callPackage ../development/python-modules/pyramid { };
 
-  pyramid_chameleon = callPackage ../development/python-modules/pyramid_chameleon { };
+  pyramid-chameleon = callPackage ../development/python-modules/pyramid-chameleon { };
 
   pyramid_exclog = callPackage ../development/python-modules/pyramid_exclog { };
 
