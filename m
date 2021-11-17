From: "Dzmitry Malyshau" <kvark@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] moz-phab: rename patch files
Date: Wed, 17 Nov 2021 20:39:18 +0000
Message-ID: <146430.patch.836ba699decf@nixpkgs.nixlore.dev>
In-Reply-To: <146430@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430/commits/836ba699decfea81318f5219830182884312b812
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/moz-phab/D131618.diff  | 13 ------------
 pkgs/applications/misc/moz-phab/default.nix   |  9 +++++----
 .../misc/moz-phab/relax-hglib-version.diff    | 13 ++++++++++++
 .../python-modules/glean-parser/default.nix   |  2 --
 .../python-modules/glean-sdk/default.nix      |  2 +-
 .../fix-spawned-process-environment.patch     | 20 +++++++++++++++++++
 .../python-modules/glean-sdk/pr-1542.patch    | 20 -------------------
 7 files changed, 39 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/misc/moz-phab/D131618.diff
 create mode 100644 pkgs/applications/misc/moz-phab/relax-hglib-version.diff
 create mode 100644 pkgs/development/python-modules/glean-sdk/fix-spawned-process-environment.patch
 delete mode 100644 pkgs/development/python-modules/glean-sdk/pr-1542.patch

diff --git a/pkgs/applications/misc/moz-phab/D131618.diff b/pkgs/applications/misc/moz-phab/D131618.diff
deleted file mode 100644
index 6d415242f465..000000000000
--- a/pkgs/applications/misc/moz-phab/D131618.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
---- a/setup.py
-+++ b/setup.py
-@@ -15,7 +15,7 @@
-     install_requires=[
-         "distro",
-         "glean-sdk>=36.0.0",
--        "python-hglib==2.6.1",
-+        "python-hglib>=2.6.2",
-         "sentry-sdk>=0.14.3",
-         "setuptools",
-     ],
-
diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
index 3ed14b69d612..9666f974957a 100644
--- a/pkgs/applications/misc/moz-phab/default.nix
+++ b/pkgs/applications/misc/moz-phab/default.nix
@@ -11,18 +11,19 @@
 }:
 
 buildPythonApplication rec {
-  pname = "MozPhab";
+  pname = "moz-phab";
   version = "0.1.99";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "MozPhab";
+    inherit version;
     sha256 = "sha256-uKoMMSp5AIvB1qTRYAh7n1+2dDLneFbssfkfTTshfcs=";
   };
 
   patches = [
     # Relax python-hglib requirement
     # https://phabricator.services.mozilla.com/D131618
-    ./D131618.diff
+    ./relax-hglib-version.diff
   ];
 
   propagatedBuildInputs = [
@@ -50,6 +51,6 @@ buildPythonApplication rec {
     homepage = "https://moz-conduit.readthedocs.io/en/latest/phabricator-user.html";
     license = licenses.mpl20;
     maintainers = [ maintainers.kvark ];
-    platforms = platforms.all;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/applications/misc/moz-phab/relax-hglib-version.diff b/pkgs/applications/misc/moz-phab/relax-hglib-version.diff
new file mode 100644
index 000000000000..6d415242f465
--- /dev/null
+++ b/pkgs/applications/misc/moz-phab/relax-hglib-version.diff
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+--- a/setup.py
++++ b/setup.py
+@@ -15,7 +15,7 @@
+     install_requires=[
+         "distro",
+         "glean-sdk>=36.0.0",
+-        "python-hglib==2.6.1",
++        "python-hglib>=2.6.2",
+         "sentry-sdk>=0.14.3",
+         "setuptools",
+     ],
+
diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
index a9b475971490..feca6979b429 100644
--- a/pkgs/development/python-modules/glean-parser/default.nix
+++ b/pkgs/development/python-modules/glean-parser/default.nix
@@ -2,7 +2,6 @@
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
-, pytest
 , pytest-runner
 , pythonOlder
 , setuptools-scm
@@ -42,7 +41,6 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
-    pytest
     pytest-runner
   ];
   disabledTests = [
diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
index ac9d4b5c7784..e729d927cdae 100644
--- a/pkgs/development/python-modules/glean-sdk/default.nix
+++ b/pkgs/development/python-modules/glean-sdk/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   patches = [
     # Fix the environment for spawned process
     # https://github.com/mozilla/glean/pull/1542
-    ./pr-1542.patch
+    ./fix-spawned-process-environment.patch
   ];
 
   cargoDeps = rustPlatform.fetchCargoTarball {
diff --git a/pkgs/development/python-modules/glean-sdk/fix-spawned-process-environment.patch b/pkgs/development/python-modules/glean-sdk/fix-spawned-process-environment.patch
new file mode 100644
index 000000000000..f9a7b2723eba
--- /dev/null
+++ b/pkgs/development/python-modules/glean-sdk/fix-spawned-process-environment.patch
@@ -0,0 +1,20 @@
+diff --git a/glean-core/python/glean/_process_dispatcher.py b/glean-core/python/glean/_process_dispatcher.py
+index 33a8b12796..a39b54a917 100644
+--- a/glean-core/python/glean/_process_dispatcher.py
++++ b/glean-core/python/glean/_process_dispatcher.py
+@@ -120,8 +120,14 @@ def dispatch(cls, func, args) -> Union[_SyncWorkWrapper, subprocess.Popen]:
+                     Path(".coveragerc").absolute()
+                 )
+ 
++            # Explicitly pass the contents of `sys.path` as `PYTHONPATH` to the
++            # subprocess so that there aren't any module search path
++            # differences.
++            python_path = ":".join(sys.path)[1:]
++
+             p = subprocess.Popen(
+-                [sys.executable, _process_dispatcher_helper.__file__, payload]
++                [sys.executable, _process_dispatcher_helper.__file__, payload],
++                env={"PYTHONPATH": python_path},
+             )
+ 
+             cls._last_process = p
diff --git a/pkgs/development/python-modules/glean-sdk/pr-1542.patch b/pkgs/development/python-modules/glean-sdk/pr-1542.patch
deleted file mode 100644
index f9a7b2723eba..000000000000
--- a/pkgs/development/python-modules/glean-sdk/pr-1542.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/glean-core/python/glean/_process_dispatcher.py b/glean-core/python/glean/_process_dispatcher.py
-index 33a8b12796..a39b54a917 100644
---- a/glean-core/python/glean/_process_dispatcher.py
-+++ b/glean-core/python/glean/_process_dispatcher.py
-@@ -120,8 +120,14 @@ def dispatch(cls, func, args) -> Union[_SyncWorkWrapper, subprocess.Popen]:
-                     Path(".coveragerc").absolute()
-                 )
- 
-+            # Explicitly pass the contents of `sys.path` as `PYTHONPATH` to the
-+            # subprocess so that there aren't any module search path
-+            # differences.
-+            python_path = ":".join(sys.path)[1:]
-+
-             p = subprocess.Popen(
--                [sys.executable, _process_dispatcher_helper.__file__, payload]
-+                [sys.executable, _process_dispatcher_helper.__file__, payload],
-+                env={"PYTHONPATH": python_path},
-             )
- 
-             cls._last_process = p
