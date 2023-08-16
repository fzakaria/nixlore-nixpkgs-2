From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpt4all: init at 2.6.1
Date: Wed, 16 Aug 2023 14:43:28 +0000
Message-ID: <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
In-Reply-To: <249553@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553/commits/d0a164bb944b3190120136a7e302269884a3c45b
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 .../python-modules/gpt4all/default.nix        | 85 +++++++++++++++++++
 .../python-modules/gpt4all/disable-copy.patch | 14 +++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/gpt4all/default.nix
 create mode 100644 pkgs/development/python-modules/gpt4all/disable-copy.patch

diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
new file mode 100644
index 000000000000..d8839e2a6712
--- /dev/null
+++ b/pkgs/development/python-modules/gpt4all/default.nix
@@ -0,0 +1,85 @@
+{ lib
+, buildPythonPackage
+, cmake
+, fetchFromGitHub
+, pytestCheckHook
+, pythonOlder
+, requests
+, shaderc
+, stdenv
+, tqdm
+, vulkan-headers
+, vulkan-loader
+, vulkan-tools
+}:
+
+let
+  version = "2.6.1";
+  src = fetchFromGitHub {
+    owner = "nomic-ai";
+    repo = "gpt4all";
+    rev = "v${version}";
+    hash = "sha256-eU2WgyPn0ZajzA2RYCD1ihUn4yXzE1wi46Z4M3KEQyM=";
+    fetchSubmodules = true;
+  };
+
+  deps = stdenv.mkDerivation rec {
+    inherit src;
+    name = "gpt4all-backend";
+    sourceRoot = "source/gpt4all-backend";
+
+    nativeBuildInputs = [
+      cmake
+    ];
+
+    buildInputs = [
+      shaderc
+      vulkan-headers
+      vulkan-loader
+      vulkan-tools
+    ];
+
+    cmakeFlags = [
+      "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=off"
+    ];
+
+    installPhase = ''
+      mkdir -p $out
+      install -m 0644 *.so $out
+    '';
+  };
+in
+buildPythonPackage rec {
+  inherit src version;
+
+  pname = "gpt4all";
+  sourceRoot = "source/gpt4all-bindings/python";
+  disabled = pythonOlder "3.8";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  propagatedBuildInputs = [
+    requests
+    tqdm
+  ];
+
+  # It'd be nice if upstream was aware of this discomfort..
+  patches = [ ./disable-copy.patch ];
+
+  postPatch = ''
+    mkdir -p gpt4all/llmodel_DO_NOT_MODIFY
+    ln -s ${deps} gpt4all/llmodel_DO_NOT_MODIFY/build
+  '';
+
+  # the tests download huge model files
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python bindings for GPT4All";
+    homepage = "https://gpt4all.io";
+    license = licenses.zpl21;
+    maintainers = with maintainers; [ bbigras ];
+  };
+}
diff --git a/pkgs/development/python-modules/gpt4all/disable-copy.patch b/pkgs/development/python-modules/gpt4all/disable-copy.patch
new file mode 100644
index 000000000000..4b9f1dae40c8
--- /dev/null
+++ b/pkgs/development/python-modules/gpt4all/disable-copy.patch
@@ -0,0 +1,14 @@
+diff --git a/setup.py b/setup.py
+index 85d22c2..775e0c3 100644
+--- a/setup.py
++++ b/setup.py
+@@ -55,9 +55,6 @@ def copy_prebuilt_C_lib(src_dir, dest_dir, dest_build_dir):
+ 
+ # NOTE: You must provide correct path to the prebuilt llmodel C library. 
+ # Specifically, the llmodel.h and C shared library are needed.
+-copy_prebuilt_C_lib(SRC_CLIB_DIRECtORY,
+-                    DEST_CLIB_DIRECTORY,
+-                    DEST_CLIB_BUILD_DIRECTORY)
+ 
+ setup(
+     name=package_name,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 662af2cff032..fbfc87c8191f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4837,6 +4837,8 @@ self: super: with self; {
 
   gpustat = callPackage ../development/python-modules/gpustat { };
 
+  gpt4all = callPackage ../development/python-modules/gpt4all { };
+
   gpxpy = callPackage ../development/python-modules/gpxpy { };
 
   gpy = callPackage ../development/python-modules/gpy { };
