From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.gradient-utils: init at 0.3.0
Date: Sat, 14 Nov 2020 21:10:12 +0000
Message-ID: <103841.patch.3dcb575c24bb@nixpkgs.nixlore.dev>
In-Reply-To: <103841@nixpkgs.nixlore.dev>
References: <103841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103841/commits/3dcb575c24bb0e3cbecf2c9e89a0ac8d35aeb767
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is the new name for the gradient_sdk package
upstream is working to replace the old sdk to a new package

(cherry picked from commit aeee8be56dc897c9d534fe2fb3a385d1669ffd0a)
---
 .../python-modules/gradient-utils/default.nix | 31 +++++++++++++++++++
 .../python-modules/gradient_sdk/default.nix   | 25 ---------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 32 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/gradient-utils/default.nix
 delete mode 100644 pkgs/development/python-modules/gradient_sdk/default.nix

diff --git a/pkgs/development/python-modules/gradient-utils/default.nix b/pkgs/development/python-modules/gradient-utils/default.nix
new file mode 100644
index 000000000000..75983b73a77f
--- /dev/null
+++ b/pkgs/development/python-modules/gradient-utils/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchPypi, buildPythonPackage, hyperopt, wheel, prometheus_client, numpy }:
+
+buildPythonPackage rec {
+  pname = "gradient-utils";
+  version = "0.3.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "tbSo1TX9PzCvXgBf49HPlHLFclql/Yo9IMSdNQytyaU=";
+  };
+
+  nativeBuildInputs = [ wheel ];
+  propagatedBuildInputs = [ hyperopt prometheus_client numpy ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "numpy = \"1.19.3\"" "numpy"
+    substituteInPlace setup.py \
+      --replace "numpy==1.19.3" "numpy"
+  '';
+
+  pythonImportsCheck = [ "gradient_utils" ];
+
+  meta = with lib; {
+    description = "Python utils and helpers library for Gradient";
+    homepage    = "https://github.com/Paperspace/gradient-utils";
+    license     = licenses.mit;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ freezeboy ];
+  };
+}
diff --git a/pkgs/development/python-modules/gradient_sdk/default.nix b/pkgs/development/python-modules/gradient_sdk/default.nix
deleted file mode 100644
index 3ee66a1c5242..000000000000
--- a/pkgs/development/python-modules/gradient_sdk/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, fetchPypi, buildPythonPackage
-, hyperopt
-}:
-
-buildPythonPackage rec {
-  pname = "gradient_sdk";
-  version = "0.0.4";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "Q9oeYjjgJf2lhxW1ypsweQAPpMglmW9PxgzMsgTqJkY=";
-  };
-
-  propagatedBuildInputs = [ hyperopt ];
-
-  pythonImportsCheck = [ "gradient_sdk" ];
-
-  meta = with stdenv.lib; {
-    description = "Gradient ML SDK";
-    homepage    = "https://github.com/Paperspace/gradient-sdk";
-    license     = licenses.mit;
-    platforms   = platforms.unix;
-    maintainers = with maintainers; [ freezeboy ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 023abc712d13..13f0edd44005 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2607,7 +2607,7 @@ in {
 
   gpyopt = callPackage ../development/python-modules/gpyopt { };
 
-  gradient_sdk = callPackage ../development/python-modules/gradient_sdk { };
+  gradient-utils = callPackage ../development/python-modules/gradient-utils { };
 
   gradient_statsd = callPackage ../development/python-modules/gradient_statsd { };
 
