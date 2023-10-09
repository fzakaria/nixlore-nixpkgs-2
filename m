From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.memory-profiler: rename from memory_profiler
Date: Mon, 09 Oct 2023 09:30:12 +0000
Message-ID: <259952.patch.bcc9e70d26f3@nixpkgs.nixlore.dev>
In-Reply-To: <259952@nixpkgs.nixlore.dev>
References: <259952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259952/commits/bcc9e70d26f31284d73089c88a3628a168d0d2db
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cramjam/default.nix        |  4 +--
 .../memory-profiler/default.nix               | 30 +++++++++++++++++++
 .../memory_profiler/default.nix               | 29 ------------------
 .../python-modules/textx/default.nix          |  1 -
 .../python-modules/textx/tests.nix            |  4 +--
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 36 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/development/python-modules/memory-profiler/default.nix
 delete mode 100644 pkgs/development/python-modules/memory_profiler/default.nix

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index b0ca3c0ac0e4..03d823812c15 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -7,7 +7,7 @@
 , brotli
 , hypothesis
 , lz4
-, memory_profiler
+, memory-profiler
 , numpy
 , py
 , pytest-benchmark
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     brotli
     hypothesis
     lz4
-    memory_profiler
+    memory-profiler
     numpy
     py
     pytest-benchmark
diff --git a/pkgs/development/python-modules/memory-profiler/default.nix b/pkgs/development/python-modules/memory-profiler/default.nix
new file mode 100644
index 000000000000..218772a1527e
--- /dev/null
+++ b/pkgs/development/python-modules/memory-profiler/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, python
+, fetchPypi
+}:
+
+python.pkgs.buildPythonPackage rec {
+  pname = "memory-profiler";
+  version = "0.61.0";
+
+  src = fetchPypi {
+    pname = "memory_profiler";
+    inherit version;
+    sha256 = "sha256-Tltz14ZKHRKS+3agPoKj5475NNBoKKaY2dradtogZ7A=";
+  };
+
+  propagatedBuildInputs = with python.pkgs; [
+    psutil # needed to profile child processes
+    matplotlib # needed for plotting memory usage
+  ];
+
+  meta = with lib; {
+    description = "A module for monitoring memory usage of a process";
+    longDescription = ''
+      This is a python module for monitoring memory consumption of a process as
+      well as line-by-line analysis of memory consumption for python programs.
+    '';
+    homepage = "https://pypi.python.org/pypi/memory_profiler";
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/memory_profiler/default.nix b/pkgs/development/python-modules/memory_profiler/default.nix
deleted file mode 100644
index 7473514cd628..000000000000
--- a/pkgs/development/python-modules/memory_profiler/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, python
-, fetchPypi
-}:
-
-python.pkgs.buildPythonPackage rec {
-  pname = "memory_profiler";
-  version = "0.61.0";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-Tltz14ZKHRKS+3agPoKj5475NNBoKKaY2dradtogZ7A=";
-  };
-
-  propagatedBuildInputs = with python.pkgs; [
-    psutil # needed to profile child processes
-    matplotlib # needed for plotting memory usage
-  ];
-
-  meta = with lib; {
-    description = "A module for monitoring memory usage of a process";
-    longDescription = ''
-      This is a python module for monitoring memory consumption of a process as
-      well as line-by-line analysis of memory consumption for python programs.
-    '';
-    homepage = "https://pypi.python.org/pypi/memory_profiler";
-    license = licenses.bsd3;
-  };
-}
diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index f9541cf23ce2..e169cbdb9b81 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -12,7 +12,6 @@
 , gprof2dot
 , html5lib
 , jinja2
-, memory_profiler
 , psutil
 , pytestCheckHook
 }:
diff --git a/pkgs/development/python-modules/textx/tests.nix b/pkgs/development/python-modules/textx/tests.nix
index af910a16119f..488c276e910f 100644
--- a/pkgs/development/python-modules/textx/tests.nix
+++ b/pkgs/development/python-modules/textx/tests.nix
@@ -4,7 +4,7 @@
 , gprof2dot
 , html5lib
 , jinja2
-, memory_profiler
+, memory-profiler
 , psutil
 , pytestCheckHook
 , setuptools
@@ -30,7 +30,7 @@ buildPythonPackage {
     gprof2dot
     html5lib
     jinja2
-    memory_profiler
+    memory-profiler
     psutil
     pytestCheckHook
     setuptools
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5c1699cc490c..15db4427393e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -218,6 +218,7 @@ mapAliases ({
   mailman-web = throw "Please use pkgs.mailman-web"; # added 2022-04-29
   manticore = throw "manticore has been removed because its dependency wasm no longer builds and is unmaintained"; # added 2023-05-20
   markerlib = throw "markerlib has been removed because it's abandoned since 2013"; # added 2023-05-19
+  memory_profiler = memory-profiler; # added 2023-10-09
   mistune_0_8 = throw "mistune_0_8 was removed because it was outdated and insecure"; # added 2022-08-12
   mistune_2_0 = mistune; # added 2022-08-12
   mox = throw "mox was removed because it is unmaintained"; # added 2023-02-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de0272a72160..82e95f2a640d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6660,7 +6660,7 @@ self: super: with self; {
 
   memory-allocator = callPackage ../development/python-modules/memory-allocator { };
 
-  memory_profiler = callPackage ../development/python-modules/memory_profiler { };
+  memory-profiler = callPackage ../development/python-modules/memory-profiler { };
 
   meraki = callPackage ../development/python-modules/meraki { };
 
