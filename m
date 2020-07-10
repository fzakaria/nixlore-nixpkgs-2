From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] rocm-device-libs: init at 3.3.0
Date: Fri, 10 Jul 2020 18:56:51 +0000
Message-ID: <92892.patch.1e5d8de06515@nixpkgs.nixlore.dev>
In-Reply-To: <92892@nixpkgs.nixlore.dev>
References: <92892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92892/commits/1e5d8de06515b2a4f4ebfdc19e9b80b8ef464fa8
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rocm-device-libs/default.nix    |  8 +++
 .../libraries/rocm-device-libs/generic.nix    | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/libraries/rocm-device-libs/default.nix
 create mode 100644 pkgs/development/libraries/rocm-device-libs/generic.nix

diff --git a/pkgs/development/libraries/rocm-device-libs/default.nix b/pkgs/development/libraries/rocm-device-libs/default.nix
new file mode 100644
index 000000000000..bbb8b2185485
--- /dev/null
+++ b/pkgs/development/libraries/rocm-device-libs/default.nix
@@ -0,0 +1,8 @@
+{ callPackage, stdenv, overrideCC, rocr, llvm, clang, lld }:
+
+callPackage ./generic.nix {
+  inherit clang lld llvm rocr;
+  stdenv = overrideCC stdenv clang;
+  tagPrefix = "rocm-ocl";
+  sha256 = "0h4aggj2766gm3grz387nbw3bn0l461walgkzmmly9a5shfc36ah";
+}
diff --git a/pkgs/development/libraries/rocm-device-libs/generic.nix b/pkgs/development/libraries/rocm-device-libs/generic.nix
new file mode 100644
index 000000000000..74fb3cc3a02a
--- /dev/null
+++ b/pkgs/development/libraries/rocm-device-libs/generic.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, clang
+, lld
+, llvm
+, rocr
+
+, source ? null
+, tagPrefix ? null
+, sha256 ? null
+}:
+# Caller *must* provide either source or both tagPrefix and sha256
+assert (isNull source) -> !(isNull tagPrefix || isNull sha256);
+let
+  version = "3.3.0";
+  srcTmp =
+    if isNull source then fetchFromGitHub {
+      owner = "RadeonOpenCompute";
+      repo = "ROCm-Device-Libs";
+      rev = "${tagPrefix}-${version}";
+      inherit sha256;
+    } else source;
+in
+stdenv.mkDerivation rec {
+  inherit version;
+
+  pname = "rocm-device-libs";
+
+  src = srcTmp;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ clang lld llvm rocr ];
+
+  cmakeBuildType = "Release";
+
+  cmakeFlags = [
+    "-DLLVM_TARGETS_TO_BUILD='AMDGPU;X86'"
+    "-DLLVM_DIR=${llvm}/lib/cmake/llvm"
+    "-DCLANG_OPTIONS_APPEND='-Wno-unused-command-line-argument;-Wno-bitwise-conditional-parentheses'"
+  ];
+
+  patchPhase = ''
+    substituteInPlace OCL.cmake \
+      --replace 'set(CLANG "''${LLVM_TOOLS_BINARY_DIR}/clang''${EXE_SUFFIX}")' 'set(CLANG "${clang}/bin/clang")'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Set of AMD-specific device-side language runtime librariesr";
+    homepage = "https://github.com/RadeonOpenCompute/ROCm-Device-Libs";
+    license = licenses.ncsa;
+    maintainers = with maintainers; [ danieldk ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89b885be3e00..64909812bf2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9235,6 +9235,10 @@ in
 
   rgbds = callPackage ../development/compilers/rgbds { };
 
+  rocm-device-libs = callPackage ../development/libraries/rocm-device-libs {
+    inherit (llvmPackages_rocm) clang lld llvm;
+  };
+
   roct = callPackage ../development/libraries/roct { };
 
   rocr = callPackage ../development/libraries/rocr { };
