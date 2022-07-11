From: "Patsakula Nikita" <pacakula@kribrum.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm-bolt: init at 14.0.1
Date: Mon, 11 Jul 2022 13:43:51 +0000
Message-ID: <181108.patch.a895038002f7@nixpkgs.nixlore.dev>
In-Reply-To: <181108@nixpkgs.nixlore.dev>
References: <181108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181108/commits/a895038002f79e6338e80cc221f5088617893f74
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/14/bolt/default.nix        | 47 +++++++++++++++++++
 .../llvm/14/bolt/fix-root-src-dir.patch       | 13 +++++
 .../development/compilers/llvm/14/default.nix |  4 ++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/14/bolt/default.nix
 create mode 100644 pkgs/development/compilers/llvm/14/bolt/fix-root-src-dir.patch

diff --git a/pkgs/development/compilers/llvm/14/bolt/default.nix b/pkgs/development/compilers/llvm/14/bolt/default.nix
new file mode 100644
index 000000000000..73710aae4187
--- /dev/null
+++ b/pkgs/development/compilers/llvm/14/bolt/default.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, llvm_meta
+, buildLlvmTools
+, monorepoSrc, runCommand
+, cmake
+, libxml2
+, libllvm
+, version
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bolt";
+  inherit version;
+
+  # Blank llvm dir just so relative path works
+  src = runCommand "llvm-src-${version}" {} ''
+    mkdir -p "$out"
+    cp -r ${monorepoSrc}/cmake "$out"
+    cp -r ${monorepoSrc}/bolt "$out"
+    mkdir -p "$out/libunwind"
+    cp -r ${monorepoSrc}/libunwind/include "$out/libunwind"
+    mkdir -p "$out/llvm"
+  '';
+
+  sourceRoot = "${src.name}/${pname}";
+
+  patches = [
+    # ./gnu-install-dirs.patch
+    # On Darwin the llvm-config is perhaps not working fine as the
+    # LLVM_MAIN_SRC_DIR is not getting set correctly, and the build fails as
+    # the include path is not correct.
+    # ./fix-root-src-dir.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libllvm libxml2 ];
+
+  cmakeFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
+  ];
+
+  outputs = [ "out" "lib" "dev" ];
+
+  meta = llvm_meta // {
+    homepage = "https://github.com/llvm/llvm-project/tree/main/bolt";
+    description = "LLVM post-link optimizer (unwrpped).";
+  };
+}
diff --git a/pkgs/development/compilers/llvm/14/bolt/fix-root-src-dir.patch b/pkgs/development/compilers/llvm/14/bolt/fix-root-src-dir.patch
new file mode 100644
index 000000000000..086c627edd70
--- /dev/null
+++ b/pkgs/development/compilers/llvm/14/bolt/fix-root-src-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 9bcc135665d0..d38679ed41e9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -74,7 +74,7 @@ if(BOLT_BUILT_STANDALONE)
+
+   set(LLVM_MAIN_INCLUDE_DIR "${MAIN_INCLUDE_DIR}" CACHE PATH "Path to llvm/include")
+   set(LLVM_BINARY_DIR "${LLVM_OBJ_ROOT}" CACHE PATH "Path to LLVM build tree")
+-  set(LLVM_MAIN_SRC_DIR "${MAIN_SRC_DIR}" CACHE PATH "Path to LLVM source tree")
++  set(LLVM_MAIN_SRC_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../llvm" CACHE PATH "Path to LLVM source tree")
+
+   find_program(LLVM_TABLEGEN_EXE "llvm-tblgen" ${LLVM_TOOLS_BINARY_DIR}
+     NO_DEFAULT_PATH)
diff --git a/pkgs/development/compilers/llvm/14/default.nix b/pkgs/development/compilers/llvm/14/default.nix
index b18b558d5b8e..cc652928e342 100644
--- a/pkgs/development/compilers/llvm/14/default.nix
+++ b/pkgs/development/compilers/llvm/14/default.nix
@@ -67,6 +67,10 @@ let
       inherit llvm_meta;
     };
 
+    bolt = callPackage ./bolt {
+      inherit llvm_meta;
+    };
+
     # `llvm` historically had the binaries.  When choosing an output explicitly,
     # we need to reintroduce `outputSpecified` to get the expected behavior e.g. of lib.get*
     llvm = tools.libllvm.out // { outputSpecified = false; };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 142456c9637b..e0b06e609216 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13673,6 +13673,8 @@ with pkgs;
   lld_13 = llvmPackages_13.lld;
   lld_14 = llvmPackages_14.lld;
 
+  bolt_14 = llvmPackages_14.bolt;
+
   lldb = llvmPackages_latest.lldb;
   lldb_5 = llvmPackages_5.lldb;
   lldb_6 = llvmPackages_6.lldb;
