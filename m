From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] python3Packages.fastparquet: 0.8.1 -> 2022.12.0
Date: Tue, 17 Jan 2023 09:31:08 +0000
Message-ID: <211210.patch.ece7dce2270c@nixpkgs.nixlore.dev>
In-Reply-To: <211210@nixpkgs.nixlore.dev>
References: <211210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211210/commits/ece7dce2270c96683b6f123caff71787a87d77ac
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastparquet/default.nix    | 36 +++++++++++++------
 .../python-modules/fastparquet/version.patch  |  7 ++++
 2 files changed, 33 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/fastparquet/version.patch

diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
index e11aac39f7e6..8b99b8747b80 100644
--- a/pkgs/development/python-modules/fastparquet/default.nix
+++ b/pkgs/development/python-modules/fastparquet/default.nix
@@ -2,6 +2,9 @@
 , buildPythonPackage
 , fetchFromGitHub
 , python
+, cython
+, setuptools
+, substituteAll
 , numba
 , numpy
 , pandas
@@ -15,8 +18,8 @@
 
 buildPythonPackage rec {
   pname = "fastparquet";
-  version = "0.8.1";
-  format = "setuptools";
+  version = "2022.12.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -24,9 +27,29 @@ buildPythonPackage rec {
     owner = "dask";
     repo = pname;
     rev = version;
-    hash = "sha256-rWrbHHcJMahaUV8+YuKkZUhdboNFUK9btjvdg74lCxc=";
+    hash = "sha256-/DSe2vZwrHHTuAXWJh9M1wCes5c4/QAVUnJVEI4Evyw=";
   };
 
+  nativeBuildInputs = [
+    cython
+    setuptools
+  ];
+
+  patches = [
+    (substituteAll {
+      src = ./version.patch;
+      inherit version;
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "'pytest-runner'," "" \
+      --replace "oldest-supported-numpy" "numpy"
+
+    sed -i '/"git", "status"/d' setup.py
+  '';
+
   propagatedBuildInputs = [
     cramjam
     fsspec
@@ -46,13 +69,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "'pytest-runner'," "" \
-      --replace "oldest-supported-numpy" "numpy"
-  '';
-
-
   # Workaround https://github.com/NixOS/nixpkgs/issues/123561
   preCheck = ''
     mv fastparquet/test .
diff --git a/pkgs/development/python-modules/fastparquet/version.patch b/pkgs/development/python-modules/fastparquet/version.patch
new file mode 100644
index 000000000000..86d80e2a411b
--- /dev/null
+++ b/pkgs/development/python-modules/fastparquet/version.patch
@@ -0,0 +1,7 @@
+diff --git a/fastparquet/_version.py b/fastparquet/_version.py
+new file mode 100644
+index 0000000..eb2c9c9
+--- /dev/null
++++ b/fastparquet/_version.py
+@@ -0,0 +1 @@
++__version__ = "@version@"
