From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Fri, 29 Apr 2022 22:02:23 +0000
Message-ID: <170618.rc862197947@nixpkgs.nixlore.dev>
In-Reply-To: <170618.rc862105332@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.rc862105332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r862197947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "skia-pathops";
> +  version = "0.7.2";
> +
> +  #skia-pathops building from source tries to build "skia" for first and it causes an error "urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>"
> +  #This is why we use wheel.
> +  format = "wheel";

Take this
```diff
diff --git a/pkgs/development/python-modules/skia-pathops/default.nix b/pkgs/development/python-modules/skia-pathops/default.nix
index e0a8f21a15a..c0ce6853e33 100644
--- a/pkgs/development/python-modules/skia-pathops/default.nix
+++ b/pkgs/development/python-modules/skia-pathops/default.nix
@@ -1,9 +1,12 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
-, autoPatchelfHook
+, cython
+, gn
+, ninja
 , setuptools
-, stdenv
+, setuptools-scm
 , pytestCheckHook
 }:
 
@@ -11,25 +14,24 @@ buildPythonPackage rec {
   pname = "skia-pathops";
   version = "0.7.2";
 
-  #skia-pathops building from source tries to build "skia" for first and it causes an error "urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>"
-  #This is why we use wheel.
-  format = "wheel";
-
-  src = fetchPypi{
-    pname = "skia_pathops";
-    inherit version format;
-    dist = "cp39";
-    python = "cp39";
-    abi = "cp39";
-    platform = "manylinux_2_17_x86_64.manylinux2014_x86_64";
-    sha256 = "GTKjh7FMlmH0pXjP10pxsBQ2rcxO89D1JrhbfT8o8qM=";
+  src = fetchPypi {
+    pname = "skia-pathops";
+    inherit version;
+    extension = "zip";
+    sha256 = "sha256-Gdhcmv77oVr5KxPIiJlk935jgvWPQsYEC0AZ6yjLppA=";
   };
 
-  buildInputs = [ stdenv.cc.cc.lib ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "build_cmd = [sys.executable, build_skia_py, build_dir]" \
+        'build_cmd = [sys.executable, build_skia_py, "--no-fetch-gn", "--no-virtualenv", "--gn-path", "${gn}/bin/gn", build_dir]'
+  '';
+
+  nativeBuildInputs = [ cython ninja setuptools-scm ];
 
   propagatedBuildInputs = [ setuptools ];
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  checkInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pathops" ];
```
