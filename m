From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pysc2: 1.2 -> 4.0
Date: Tue, 04 Oct 2022 11:41:34 +0000
Message-ID: <194403.patch.1fb0529f55a3@nixpkgs.nixlore.dev>
In-Reply-To: <194403@nixpkgs.nixlore.dev>
References: <194403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194403/commits/1fb0529f55a31546e478203f1b0af2a72ce1f885
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysc2/default.nix          | 31 +++++----
 .../pysc2/fix-setup-for-py3.patch             | 64 -------------------
 .../parameterize-runconfig-sc2path.patch      | 14 ++--
 .../python-modules/pysc2/remove_enum32.patch  | 12 ++++
 4 files changed, 37 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pysc2/fix-setup-for-py3.patch
 create mode 100644 pkgs/development/python-modules/pysc2/remove_enum32.patch

diff --git a/pkgs/development/python-modules/pysc2/default.nix b/pkgs/development/python-modules/pysc2/default.nix
index 10040928ad24..79879ae7eb9b 100644
--- a/pkgs/development/python-modules/pysc2/default.nix
+++ b/pkgs/development/python-modules/pysc2/default.nix
@@ -1,8 +1,9 @@
 { buildPythonPackage
 , lib
-, fetchFromGitHub
 , absl-py
-, enum34
+, deepdiff
+, dm_env
+, fetchFromGitHub
 , future
 , mock
 , mpyq
@@ -10,26 +11,29 @@
 , portpicker
 , protobuf
 , pygame
+, pythonRelaxDepsHook
+, requests
 , s2clientprotocol
-, six
-, websocket-client
+, s2protocol
 , sc2-headless
+, sk-video
+, websocket-client
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "PySC2";
-  version = "1.2";
+  version = "4.0";
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "pysc2";
-    rev = "39f84b01d662eb58b3d95791f59208c210afd4e7";
-    sha256 = "0dfbc2krd2rys1ji75ng2nl0ki8nhnylxljcp287bfb8qyz2m25p";
+    rev = "v${version}";
+    hash = "sha256-70Uqs30Dyq1u+e1CTR8mO/rzZangBvgY0ah2l7VJLhQ=";
   };
 
   patches = [
-    ./fix-setup-for-py3.patch
     ./parameterize-runconfig-sc2path.patch
+    ./remove_enum32.patch
   ];
 
   postPatch = ''
@@ -39,18 +43,19 @@ buildPythonPackage {
 
   propagatedBuildInputs = [
     absl-py
-    enum34
-    future
+    deepdiff
+    dm_env # https://github.com/deepmind/dm_env
     mock
     mpyq
     numpy
     portpicker
     protobuf
     pygame
+    requests
     s2clientprotocol
-    six
+    s2protocol # https://github.com/Blizzard/s2protocol
+    sk-video # https://www.scikit-video.org/stable/
     websocket-client
-    sc2-headless
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/pysc2/fix-setup-for-py3.patch b/pkgs/development/python-modules/pysc2/fix-setup-for-py3.patch
deleted file mode 100644
index b1a2b4e2350a..000000000000
--- a/pkgs/development/python-modules/pysc2/fix-setup-for-py3.patch
+++ /dev/null
@@ -1,64 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 020768f..13c2b67 100755
---- a/setup.py
-+++ b/setup.py
-@@ -17,6 +17,8 @@ from __future__ import absolute_import
- from __future__ import division
- from __future__ import print_function
- 
-+import sys
-+
- from setuptools import setup
- 
- description = """PySC2 - StarCraft II Learning Environment
-@@ -36,6 +38,27 @@ some initial research results using the environment.
- Read the README at https://github.com/deepmind/pysc2 for more information.
- """
- 
-+requires = [
-+    'absl-py>=0.1.0',
-+    'future',
-+    'mock',
-+    'mpyq',
-+    'numpy>=1.10',
-+    'portpicker>=1.2.0',
-+    'protobuf>=2.6',
-+    'pygame',
-+    's2clientprotocol>=3.19.0.58400.0',
-+    'six',
-+    'websocket-client',
-+]
-+
-+if sys.version_info[0] == 2:
-+    requires.append('futures')
-+
-+if (sys.version_info[0] == 2
-+        or (sys.version_info[0] == 3 and sys.version_info[1] < 4)):
-+    requires.append('enum34')
-+
- setup(
-     name='PySC2',
-     version='1.2',
-@@ -56,21 +79,7 @@ setup(
-         'pysc2.run_configs',
-         'pysc2.tests',
-     ],
--    install_requires=[
--        'absl-py>=0.1.0',
--        'enum34',
--        'future',
--        'futures',
--        'mock',
--        'mpyq',
--        'numpy>=1.10',
--        'portpicker>=1.2.0',
--        'protobuf>=2.6',
--        'pygame',
--        's2clientprotocol>=3.19.0.58400.0',
--        'six',
--        'websocket-client',
--    ],
-+    install_requires=requires,
-     entry_points={
-         'console_scripts': [
-             'pysc2_agent = pysc2.bin.agent:entry_point',
diff --git a/pkgs/development/python-modules/pysc2/parameterize-runconfig-sc2path.patch b/pkgs/development/python-modules/pysc2/parameterize-runconfig-sc2path.patch
index be667503d47c..1a13de46f98d 100644
--- a/pkgs/development/python-modules/pysc2/parameterize-runconfig-sc2path.patch
+++ b/pkgs/development/python-modules/pysc2/parameterize-runconfig-sc2path.patch
@@ -1,11 +1,11 @@
 diff --git a/pysc2/run_configs/platforms.py b/pysc2/run_configs/platforms.py
-index 5cd84f9..1923cb7 100644
+index 1cd414e..0df6814 100644
 --- a/pysc2/run_configs/platforms.py
 +++ b/pysc2/run_configs/platforms.py
-@@ -119,12 +119,9 @@ class Linux(LocalBase):
-   """Config to run on Linux."""
- 
-   def __init__(self):
+@@ -166,12 +166,9 @@ class Linux(LocalBase):
+   ]
+
+   def __init__(self, version=None):
 -    base_dir = os.environ.get("SC2PATH", "~/StarCraftII")
 +    base_dir = os.environ.get("SC2PATH", "@sc2path@")
      base_dir = os.path.expanduser(base_dir)
@@ -13,6 +13,6 @@ index 5cd84f9..1923cb7 100644
 -    env["LD_LIBRARY_PATH"] = ":".join(filter(None, [
 -        os.environ.get("LD_LIBRARY_PATH"),
 -        os.path.join(base_dir, "Libs/")]))
-     super(Linux, self).__init__(base_dir, "SC2_x64", env=env)
- 
+     super(Linux, self).__init__(base_dir, "SC2_x64", version=version, env=env)
+
    @classmethod
diff --git a/pkgs/development/python-modules/pysc2/remove_enum32.patch b/pkgs/development/python-modules/pysc2/remove_enum32.patch
new file mode 100644
index 000000000000..67390067de22
--- /dev/null
+++ b/pkgs/development/python-modules/pysc2/remove_enum32.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index 83282dd..0b99506 100755
+--- a/setup.py
++++ b/setup.py
+@@ -67,7 +67,6 @@ setup(
+         'absl-py>=0.1.0',
+         'deepdiff',
+         'dm_env',
+-        'enum34',
+         'mock',
+         'mpyq',
+         'numpy>=1.10',
