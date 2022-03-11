From: "Guillaume Desforges" <guillaume.desforges.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages."path.py": 12.0.1 -> 15.1.2
Date: Fri, 11 Mar 2022 22:38:14 +0000
Message-ID: <163709.patch.1014654bfaaf@nixpkgs.nixlore.dev>
In-Reply-To: <163709@nixpkgs.nixlore.dev>
References: <163709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163709/commits/1014654bfaafbd7774ae591f0744a8c988b8cef8
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/path.py/default.nix        | 50 -------------------
 .../python-modules/path/default.nix           | 42 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 +-
 3 files changed, 46 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/development/python-modules/path.py/default.nix
 create mode 100644 pkgs/development/python-modules/path/default.nix

diff --git a/pkgs/development/python-modules/path.py/default.nix b/pkgs/development/python-modules/path.py/default.nix
deleted file mode 100644
index e49b1ceb462c..000000000000
--- a/pkgs/development/python-modules/path.py/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools-scm
-, pytestCheckHook
-, pytest-flake8
-, glibcLocales
-, packaging
-, isPy38
-, importlib-metadata
-, fetchpatch
-}:
-
-buildPythonPackage rec {
-  pname = "path.py";
-  version = "12.0.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "9f2169633403aa0423f6ec000e8701dd1819526c62465f5043952f92527fea0f";
-  };
-
-  checkInputs = [ pytestCheckHook pytest-flake8 glibcLocales packaging ];
-  buildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [
-    importlib-metadata
-  ];
-
-  LC_ALL = "en_US.UTF-8";
-
-  meta = {
-    description = "A module wrapper for os.path";
-    homepage = "https://github.com/jaraco/path.py";
-    license = lib.licenses.mit;
-  };
-
-  # ignore performance test which may fail when the system is under load
-  # test_version fails with 3.8 https://github.com/jaraco/path.py/issues/172
-  disabledTests = [ "TestPerformance" ] ++ lib.optionals isPy38 [ "test_version"];
-
-  dontUseSetuptoolsCheck = true;
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/jaraco/path.py/commit/02eb16f0eb2cdc0015972ce963357aaa1cd0b84b.patch";
-      sha256 = "0bqa8vjwil7jn35a6984adcm24pvv3pjkhszv10qv6yr442d1mk9";
-    })
-  ];
-
-}
diff --git a/pkgs/development/python-modules/path/default.nix b/pkgs/development/python-modules/path/default.nix
new file mode 100644
index 000000000000..0d78593e6361
--- /dev/null
+++ b/pkgs/development/python-modules/path/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools-scm
+, pytestCheckHook
+, pytest-flake8
+, glibcLocales
+, packaging
+, isPy38
+, importlib-metadata
+, fetchpatch
+}:
+
+buildPythonPackage rec {
+  pname = "path";
+  version = "15.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "u2Ka79hoJb8hyLz6D4aRpuWr3D5D1Qtib+aqxbE/YLc=";
+  };
+
+  checkInputs = [ pytestCheckHook pytest-flake8 glibcLocales packaging ];
+  buildInputs = [ setuptools-scm ];
+  propagatedBuildInputs = [
+    importlib-metadata
+  ];
+
+  LC_ALL = "en_US.UTF-8";
+
+  meta = {
+    description = "A module wrapper for os.path";
+    homepage = "https://github.com/jaraco/path";
+    license = lib.licenses.mit;
+  };
+
+  # ignore performance test which may fail when the system is under load
+  # test_version fails with 3.8 https://github.com/jaraco/path.py/issues/172
+  disabledTests = [ "TestPerformance" ];
+
+  dontUseSetuptoolsCheck = true;
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e9fb29a35f5..621c8bd4a2c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5964,6 +5964,8 @@ in {
 
   patch-ng = callPackage ../development/python-modules/patch-ng { };
 
+  path = callPackage ../development/python-modules/path { };
+
   path-and-address = callPackage ../development/python-modules/path-and-address { };
 
   pathlib2 = callPackage ../development/python-modules/pathlib2 { };
@@ -5972,7 +5974,8 @@ in {
 
   pathos = callPackage ../development/python-modules/pathos { };
 
-  pathpy = callPackage ../development/python-modules/path.py { };
+  # backward compatibility in nixpkgs
+  pathpy = self.path;
 
   pathspec = callPackage ../development/python-modules/pathspec { };
 
