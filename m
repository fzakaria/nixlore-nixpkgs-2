From: "ento" <ento+github@i.pearlwaffles.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pip-tools: Ignore tests failing due to upstream issue
Date: Mon, 05 Sep 2022 06:25:48 +0000
Message-ID: <189810.patch.35145845b53a@nixpkgs.nixlore.dev>
In-Reply-To: <189810@nixpkgs.nixlore.dev>
References: <189810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189810/commits/35145845b53a97e39ca51e06f5027863d91b95ed
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bug in ensurepip, coupled with how Nix sets up build
environments, was causing tests to fail:
https://github.com/python/cpython/issues/90355

The bug has been fixed in Python 3.10.6 but hasn't been
shipped to 3.8/3.9 lines.
---
 .../python-modules/pip-tools/default.nix      | 18 +++++++++++++---
 .../fix-setup-py-bad-syntax-detection.patch   | 21 -------------------
 2 files changed, 15 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 84521397a707..60c3fef03da9 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -8,6 +8,7 @@
 , pip
 , pytest-xdist
 , pytestCheckHook
+, pythonAtLeast
 , pythonOlder
 , setuptools
 , setuptools-scm
@@ -26,8 +27,6 @@ buildPythonPackage rec {
     hash = "sha256-Oeiu5GVEbgInjYDb69QyXR3YYzJI9DITxzol9Y59ilU=";
   };
 
-  patches = [ ./fix-setup-py-bad-syntax-detection.patch ];
-
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -56,7 +55,20 @@ buildPythonPackage rec {
     "network"
     "test_direct_reference_with_extras"
     "test_local_duplicate_subdependency_combined"
-  ];
+  ] ++ (lib.optional (pythonAtLeast "3.8" && pythonOlder "3.10")
+    # Ignore test_cli_compile.py's `test_bad_setup_file` test case on Python
+    # versions that don't yet include a fix for this issue with `ensurepip`:
+    # https://github.com/python/cpython/issues/90355
+    #
+    # pip-compile uses `build.util.project_wheel_metadata()` to get dependencies
+    # from project setup files, and `build.env.IsolatedEnvBuilder`, a class used
+    # by `project_wheel_metadata()`, has code that gets the version of `pip` that's
+    # installed in its isolated env. The bug in `ensurepip` causes the isolated
+    # env to have no `pip` package installed if it's found in an outer environment,
+    # This happnes to be the case with Nix build environments, which results in a
+    # `StopIteration` exception in `IsolatedEnvBuilder`, causing this test case to fail.
+    "test_bad_setup_file"
+  );
 
   pythonImportsCheck = [
     "piptools"
diff --git a/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch b/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch
deleted file mode 100644
index 6a88222139e1..000000000000
--- a/pkgs/development/python-modules/pip-tools/fix-setup-py-bad-syntax-detection.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --color -ru a/piptools/scripts/compile.py b/piptools/scripts/compile.py
---- a/piptools/scripts/compile.py	2022-06-30 11:24:26.000000000 +0200
-+++ b/piptools/scripts/compile.py	2022-08-01 13:40:58.392515765 +0200
-@@ -6,7 +6,7 @@
- from typing import IO, Any, BinaryIO, List, Optional, Tuple, Union, cast
- 
- import click
--from build import BuildBackendException
-+from build import BuildException
- from build.util import project_wheel_metadata
- from click.utils import LazyFile, safecall
- from pip._internal.commands import create_command
-@@ -421,7 +421,7 @@
-                 metadata = project_wheel_metadata(
-                     os.path.dirname(os.path.abspath(src_file))
-                 )
--            except BuildBackendException as e:
-+            except (BuildException,StopIteration) as e:
-                 log.error(str(e))
-                 log.error(f"Failed to parse {os.path.abspath(src_file)}")
-                 sys.exit(2)
