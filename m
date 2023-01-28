From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] libclc: move into `llvmPackages`
Date: Sat, 28 Jan 2023 18:42:04 +0000
Message-ID: <213202.patch.7ee7141d76d8@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202/commits/7ee7141d76d81ada2dd234c2ea7fc803b67e9360
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should let us avoid version mismatch between libclc and the LLVM
version it uses; i.e. trying to build libclc 15.0.6 with LLVM 14.x

note the TODO within; `llvmPackages_git.libclc` does not currently eval
---
 .../development/compilers/llvm/15/default.nix |  4 ++
 .../compilers/llvm/15/libclc/default.nix      | 55 +++++++++++++++++++
 .../compilers/llvm/git/default.nix            |  4 ++
 .../compilers/llvm/git/libclc/default.nix     | 55 +++++++++++++++++++
 .../spirv-llvm-translator/default.nix         |  2 +
 pkgs/development/libraries/libclc/default.nix | 44 ---------------
 pkgs/top-level/all-packages.nix               |  4 +-
 7 files changed, 121 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/15/libclc/default.nix
 create mode 100644 pkgs/development/compilers/llvm/git/libclc/default.nix
 delete mode 100644 pkgs/development/libraries/libclc/default.nix

diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
index d4fd2d9bec6d..6a865d42b71e 100644
--- a/pkgs/development/compilers/llvm/15/default.nix
+++ b/pkgs/development/compilers/llvm/15/default.nix
@@ -306,6 +306,10 @@ in let
 
     libcxxStdenv = overrideCC stdenv buildLlvmTools.libcxxClang;
 
+    libclc = callPackage ./libclc {
+      inherit llvm_meta targetLlvm;
+    };
+
     libcxxabi = let
       # CMake will "require" a compiler capable of compiling C++ programs
       # cxx-header's build does not actually use one so it doesn't really matter
diff --git a/pkgs/development/compilers/llvm/15/libclc/default.nix b/pkgs/development/compilers/llvm/15/libclc/default.nix
new file mode 100644
index 000000000000..a589b1336ed2
--- /dev/null
+++ b/pkgs/development/compilers/llvm/15/libclc/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, llvm_meta
+, monorepoSrc
+, runCommand
+, cmake
+, ninja
+, python3
+, llvm
+, targetLlvm
+, clang-unwrapped
+, spirv-llvm-translator
+, version
+} @ args:
+
+let
+  llvm = if stdenv.buildPlatform == stdenv.hostPlatform then args.llvm else targetLlvm;
+  spirv = spirv-llvm-translator.override {
+    llvm = args.llvm; # use LLVM for the build platform here, not targetLlvm
+  };
+in
+
+stdenv.mkDerivation rec {
+  pname = "libclc";
+  inherit version;
+
+  src = runCommand "${pname}-src-${version}" {} ''
+    mkdir -p "$out"
+    cp -r ${monorepoSrc}/cmake "$out"
+    cp -r ${monorepoSrc}/${pname} "$out"
+  '';
+  sourceRoot = "${src.name}/${pname}";
+
+  # cmake expects all required binaries to be in the same place, so it will not be able to find clang without the patch
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace 'find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
+                'find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH )' \
+      --replace 'find_program( LLVM_SPIRV llvm-spirv PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
+                'find_program( LLVM_SPIRV llvm-spirv PATHS "${spirv}/bin" NO_DEFAULT_PATH )'
+  '';
+
+  nativeBuildInputs = [ cmake ninja python3 spirv ];
+  buildInputs = [ llvm clang-unwrapped ];
+  strictDeps = true;
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  meta = llvm_meta // {
+    homepage = "http://libclc.llvm.org/";
+    description = "Implementation of the library requirements of the OpenCL C programming language";
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/development/compilers/llvm/git/default.nix b/pkgs/development/compilers/llvm/git/default.nix
index 3a1a472d6cda..e41ea98a3d5c 100644
--- a/pkgs/development/compilers/llvm/git/default.nix
+++ b/pkgs/development/compilers/llvm/git/default.nix
@@ -258,6 +258,10 @@ let
 
     libcxxStdenv = overrideCC stdenv buildLlvmTools.libcxxClang;
 
+    libclc = callPackage ./libclc {
+      inherit llvm_meta targetLlvm;
+    };
+
     libcxxabi = let
       # CMake will "require" a compiler capable of compiling C++ programs
       # cxx-header's build does not actually use one so it doesn't really matter
diff --git a/pkgs/development/compilers/llvm/git/libclc/default.nix b/pkgs/development/compilers/llvm/git/libclc/default.nix
new file mode 100644
index 000000000000..a589b1336ed2
--- /dev/null
+++ b/pkgs/development/compilers/llvm/git/libclc/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, llvm_meta
+, monorepoSrc
+, runCommand
+, cmake
+, ninja
+, python3
+, llvm
+, targetLlvm
+, clang-unwrapped
+, spirv-llvm-translator
+, version
+} @ args:
+
+let
+  llvm = if stdenv.buildPlatform == stdenv.hostPlatform then args.llvm else targetLlvm;
+  spirv = spirv-llvm-translator.override {
+    llvm = args.llvm; # use LLVM for the build platform here, not targetLlvm
+  };
+in
+
+stdenv.mkDerivation rec {
+  pname = "libclc";
+  inherit version;
+
+  src = runCommand "${pname}-src-${version}" {} ''
+    mkdir -p "$out"
+    cp -r ${monorepoSrc}/cmake "$out"
+    cp -r ${monorepoSrc}/${pname} "$out"
+  '';
+  sourceRoot = "${src.name}/${pname}";
+
+  # cmake expects all required binaries to be in the same place, so it will not be able to find clang without the patch
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace 'find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
+                'find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH )' \
+      --replace 'find_program( LLVM_SPIRV llvm-spirv PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
+                'find_program( LLVM_SPIRV llvm-spirv PATHS "${spirv}/bin" NO_DEFAULT_PATH )'
+  '';
+
+  nativeBuildInputs = [ cmake ninja python3 spirv ];
+  buildInputs = [ llvm clang-unwrapped ];
+  strictDeps = true;
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  meta = llvm_meta // {
+    homepage = "http://libclc.llvm.org/";
+    description = "Implementation of the library requirements of the OpenCL C programming language";
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/development/compilers/spirv-llvm-translator/default.nix b/pkgs/development/compilers/spirv-llvm-translator/default.nix
index 19fa928a4d0e..8320f49792af 100644
--- a/pkgs/development/compilers/spirv-llvm-translator/default.nix
+++ b/pkgs/development/compilers/spirv-llvm-translator/default.nix
@@ -9,6 +9,8 @@
 }:
 
 let
+   # TODO(rrbutani): use release-version instead of version to support
+   # `llvmPackages_git`.
   llvmMajor = lib.versions.major llvm.version;
   isROCm = lib.hasPrefix "rocm" llvm.pname;
 
diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
deleted file mode 100644
index e51d6b41f599..000000000000
--- a/pkgs/development/libraries/libclc/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, ninja, cmake, python3, llvmPackages, spirv-llvm-translator }:
-
-let
-  llvm = llvmPackages.llvm;
-  clang-unwrapped = llvmPackages.clang-unwrapped;
-  spirv = spirv-llvm-translator.override { inherit llvm; };
-in
-
-stdenv.mkDerivation rec {
-  pname = "libclc";
-  version = "15.0.7";
-
-  src = fetchFromGitHub {
-    owner = "llvm";
-    repo = "llvm-project";
-    rev = "llvmorg-${version}";
-    sha256 = "sha256-wjuZQyXQ/jsmvy6y1aksCcEDXGBjuhpgngF3XQJ/T4s=";
-  };
-  sourceRoot = "source/libclc";
-
-  # cmake expects all required binaries to be in the same place, so it will not be able to find clang without the patch
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace 'find_program( LLVM_CLANG clang PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
-                'find_program( LLVM_CLANG clang PATHS "${clang-unwrapped}/bin" NO_DEFAULT_PATH )' \
-      --replace 'find_program( LLVM_SPIRV llvm-spirv PATHS ''${LLVM_BINDIR} NO_DEFAULT_PATH )' \
-                'find_program( LLVM_SPIRV llvm-spirv PATHS "${spirv}/bin" NO_DEFAULT_PATH )'
-  '';
-
-  nativeBuildInputs = [ cmake ninja python3 spirv ];
-  buildInputs = [ llvm clang-unwrapped ];
-  strictDeps = true;
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-  ];
-
-  meta = with lib; {
-    broken = stdenv.isDarwin;
-    homepage = "http://libclc.llvm.org/";
-    description = "Implementation of the library requirements of the OpenCL C programming language";
-    license = licenses.mit;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9112b638996c..dfd35ae31d7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21192,9 +21192,7 @@ with pkgs;
 
   libcint = callPackage ../development/libraries/libcint { };
 
-  libclc = callPackage ../development/libraries/libclc {
-    llvmPackages = llvmPackages_latest;
-  };
+  libclc  = llvmPackages_latest.libclc;
 
   libcli = callPackage ../development/libraries/libcli { };
 
