From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vosk-python: init 0.3.45
Date: Thu, 04 Aug 2022 18:36:22 +0000
Message-ID: <185148.patch.809e8885400b@nixpkgs.nixlore.dev>
In-Reply-To: <185148@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148/commits/809e8885400b76e0f0eff668fcaa3b21e71e77ee
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Reuben Steenekamp <reuben.steenekamp@gmail.com>
---
 .../python-modules/vosk-python/default.nix    | 49 +++++++++++++++++++
 .../vosk-python/fix-paths.patch               | 39 +++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/vosk-python/default.nix
 create mode 100644 pkgs/development/python-modules/vosk-python/fix-paths.patch

diff --git a/pkgs/development/python-modules/vosk-python/default.nix b/pkgs/development/python-modules/vosk-python/default.nix
new file mode 100644
index 000000000000..86a996c12711
--- /dev/null
+++ b/pkgs/development/python-modules/vosk-python/default.nix
@@ -0,0 +1,49 @@
+{ buildPythonPackage
+, cffi
+, srt
+, tqdm
+, requests
+, websockets
+, substituteAll
+, vosk-api
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "python-vosk";
+  inherit (vosk-api) src version;
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      vosk_api = vosk-api;
+    })
+  ];
+
+  propagatedBuildInputs = [
+    cffi
+    srt
+    tqdm
+    requests
+    websockets
+  ];
+
+  # No tests.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "vosk"
+  ];
+
+  postPatch = ''
+    cd python
+  '';
+
+  meta = with lib; {
+    description = "Python bindings for VOSK API";
+    homepage = "https://github.com/alphacep/vosk-api";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/vosk-python/fix-paths.patch b/pkgs/development/python-modules/vosk-python/fix-paths.patch
new file mode 100644
index 000000000000..4bf5c8fc75c9
--- /dev/null
+++ b/pkgs/development/python-modules/vosk-python/fix-paths.patch
@@ -0,0 +1,39 @@
+diff --git a/python/setup.py b/python/setup.py
+index dcfa5de..245f54e 100644
+--- a/python/setup.py
++++ b/python/setup.py
+@@ -53,7 +53,6 @@ setuptools.setup(
+     long_description_content_type="text/markdown",
+     url="https://github.com/alphacep/vosk-api",
+     packages=setuptools.find_packages(),
+-    package_data = {'vosk': ['*.so', '*.dll', '*.dyld']},
+     entry_points = {
+         'console_scripts': ['vosk-transcriber=vosk.transcriber.cli:main'],
+     },
+diff --git a/python/vosk/__init__.py b/python/vosk/__init__.py
+index 87cccad..d1c73b1 100644
+--- a/python/vosk/__init__.py
++++ b/python/vosk/__init__.py
+@@ -19,7 +19,7 @@ MODEL_DIRS = [os.getenv("VOSK_MODEL_PATH"), Path("/usr/share/vosk"),
+         Path.home() / "AppData/Local/vosk", Path.home() / ".cache/vosk"]
+ 
+ def open_dll():
+-    dlldir = os.path.abspath(os.path.dirname(__file__))
++    dlldir = "@vosk_api@/lib"
+     if sys.platform == "win32":
+         # We want to load dependencies too
+         os.environ["PATH"] = dlldir + os.pathsep + os.environ["PATH"]
+diff --git a/python/vosk_builder.py b/python/vosk_builder.py
+index 902910d..88bcac8 100644
+--- a/python/vosk_builder.py
++++ b/python/vosk_builder.py
+@@ -3,8 +3,7 @@
+ import os
+ from cffi import FFI
+ 
+-vosk_root=os.environ.get("VOSK_SOURCE", "..")
+-cpp_command = "cpp " + vosk_root + "/src/vosk_api.h"
++cpp_command = "cpp @vosk_api@/include/vosk_api.h"
+ 
+ ffibuilder = FFI()
+ ffibuilder.set_source("vosk.vosk_cffi", None)
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fef6b0d2445..c725b2a4bd6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12802,6 +12802,8 @@ self: super: with self; {
 
   volvooncall = callPackage ../development/python-modules/volvooncall { };
 
+  vosk-python = callPackage ../development/python-modules/vosk-python { };
+
   vowpalwabbit = callPackage ../development/python-modules/vowpalwabbit { };
 
   vpk = callPackage ../development/python-modules/vpk { };
