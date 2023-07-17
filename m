From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.paddle-bfloat: build from source
Date: Mon, 17 Jul 2023 03:16:25 +0000
Message-ID: <243898.patch.e2b823a8fa9e@nixpkgs.nixlore.dev>
In-Reply-To: <243898@nixpkgs.nixlore.dev>
References: <243898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243898/commits/e2b823a8fa9e5d1d05dec67744ad81a7d068b230
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paddle-bfloat/default.nix  | 43 +++++++++++++++++++
 .../paddle_bfloat/binary-hashes.nix           | 11 -----
 .../python-modules/paddle_bfloat/default.nix  | 37 ----------------
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 44 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/python-modules/paddle-bfloat/default.nix
 delete mode 100644 pkgs/development/python-modules/paddle_bfloat/binary-hashes.nix
 delete mode 100644 pkgs/development/python-modules/paddle_bfloat/default.nix

diff --git a/pkgs/development/python-modules/paddle-bfloat/default.nix b/pkgs/development/python-modules/paddle-bfloat/default.nix
new file mode 100644
index 000000000000..b579a6a83762
--- /dev/null
+++ b/pkgs/development/python-modules/paddle-bfloat/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pythonAtLeast
+, numpy
+}:
+let
+  pname = "paddle-bfloat";
+  version = "0.1.7";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "paddle_bfloat";
+    inherit version;
+    hash = "sha256-mrjQCtLsXOvqeHHMjuMx65FvMfZ2+wTh1ao9ZJE+9xw=";
+  };
+
+  postPatch = ''
+    sed '1i#include <memory>' -i bfloat16.cc # gcc12
+  '';
+
+  disabled = pythonOlder "3.9" || pythonAtLeast "3.12";
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "paddle_bfloat" ];
+
+# upstream has no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Paddle numpy bfloat16 package";
+    homepage = "https://pypi.org/project/paddle-bfloat";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/development/python-modules/paddle_bfloat/binary-hashes.nix b/pkgs/development/python-modules/paddle_bfloat/binary-hashes.nix
deleted file mode 100644
index 602f1759bc5c..000000000000
--- a/pkgs/development/python-modules/paddle_bfloat/binary-hashes.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  cp39 = {
-    hash = "sha256-qD94RBvzlCDf0mXSszmZw0ilN8p4/5gDpDbBRgEMHZs=";
-  };
-  cp310 = {
-    hash = "sha256-vjUVESLiqPY+r7K5eUlYPX3hK3QtQ8/H1LIz5lZtrMg=";
-  };
-  cp311 = {
-    hash = "sha256-6IVD8DjTMHqD+yZPXP16Do9QQzJbOPxSEbHXVAJbQp8=";
-  };
-}
diff --git a/pkgs/development/python-modules/paddle_bfloat/default.nix b/pkgs/development/python-modules/paddle_bfloat/default.nix
deleted file mode 100644
index 263485187a03..000000000000
--- a/pkgs/development/python-modules/paddle_bfloat/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-, pythonAtLeast
-, python
-}:
-let
-  pname = "paddle_bfloat";
-  version = "0.1.7";
-  format = "wheel";
-  pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
-  binary-hash = (import ./binary-hashes.nix)."${pyShortVersion}" or {};
-  src = fetchPypi ({
-    inherit pname version format;
-    dist = pyShortVersion;
-    python = pyShortVersion;
-    abi = pyShortVersion;
-    platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
-  } // binary-hash);
-in
-buildPythonPackage {
-  inherit pname version format src;
-
-  disabled = pythonOlder "3.9" || pythonAtLeast "3.12";
-
-  propagatedBuildInputs = [
-  ];
-
-  meta = with lib; {
-    description = "Paddle numpy bfloat16 package";
-    homepage = "https://pypi.org/project/paddle-bfloat";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d63c3297832e..48fd7202bbc3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1169,7 +1169,7 @@ self: super: with self; {
 
   pad4pi = callPackage ../development/python-modules/pad4pi { };
 
-  paddle_bfloat = callPackage ../development/python-modules/paddle_bfloat { };
+  paddle-bfloat = callPackage ../development/python-modules/paddle-bfloat { };
 
   paddle2onnx = callPackage ../development/python-modules/paddle2onnx { };
 
