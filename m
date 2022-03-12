From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_14.flang: init
Date: Sat, 12 Mar 2022 18:08:15 +0000
Message-ID: <163878.patch.84c7d131d96b@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878/commits/84c7d131d96bfe5dea8d284c5a2423bf6ada6a4d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/14/default.nix |  4 ++
 .../compilers/llvm/14/flang/default.nix       | 60 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/14/flang/default.nix

diff --git a/pkgs/development/compilers/llvm/14/default.nix b/pkgs/development/compilers/llvm/14/default.nix
index e97a8b9229e7..fe0f2d381f14 100644
--- a/pkgs/development/compilers/llvm/14/default.nix
+++ b/pkgs/development/compilers/llvm/14/default.nix
@@ -134,6 +134,10 @@ let
       inherit llvm_meta;
     };
 
+    flang = callPackage ./flang {
+      inherit llvm_meta;
+    };
+
     # Below, is the LLVM bootstrapping logic. It handles building a
     # fully LLVM toolchain from scratch. No GCC toolchain should be
     # pulled in. As a consequence, it is very quick to build different
diff --git a/pkgs/development/compilers/llvm/14/flang/default.nix b/pkgs/development/compilers/llvm/14/flang/default.nix
new file mode 100644
index 000000000000..c1a56d5f6dea
--- /dev/null
+++ b/pkgs/development/compilers/llvm/14/flang/default.nix
@@ -0,0 +1,60 @@
+{ lib, stdenv, llvm_meta
+, buildLlvmTools
+, symlinkJoin
+, monorepoSrc, runCommand
+, cmake
+, libclang
+, libllvm
+, libxml2
+, lit
+, mlir
+, version
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flang";
+  inherit version;
+
+  src = runCommand "${pname}-src-${version}" {} ''
+    mkdir -p "$out"
+    cp -r ${monorepoSrc}/cmake "$out"
+    cp -r ${monorepoSrc}/${pname} "$out"
+    mkdir -p "$out/llvm/utils"
+    cp -r ${monorepoSrc}/llvm/utils/unittest -t "$out/llvm/utils"
+  '';
+
+  sourceRoot = "${src.name}/${pname}";
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libclang libllvm libxml2 mlir ];
+
+  cmakeFlags = [
+    "-DCLANG_DIR=${libclang.dev}/lib/cmake/clang"
+    "-DMLIR_DIR=${mlir.dev}/lib/cmake/mlir"
+    "-DMLIR_TABLEGEN_EXE=${buildLlvmTools.mlir}/bin/mlir-tblgen"
+    "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
+    "-DLLVM_LIT_ARGS=-v"
+    "-DLLVM_BUILD_MAIN_SRC_DIR=${src}/llvm"
+  ];
+
+  doCheck = true;
+
+  checkTarget = "check-all";
+
+  # Point tests to new 'tools dir' that contains all tools + llvm-config (from .dev output)
+  # Only need it for /bin but symlinkJoin links over other directories too
+  postPatch =
+    let llvmToolsDir = symlinkJoin { name = "llvm-tools"; paths = [ libllvm libllvm.dev ]; };
+    in ''
+    for x in test/lit.site.cfg.py.in test/Unit/lit.site.cfg.py.in test/NonGtestUnit/lit.site.cfg.py.in; do
+      substituteInPlace "$x" --replace "@LLVM_TOOLS_DIR@" "${llvmToolsDir}/bin"
+    done
+  '';
+
+  meta = llvm_meta // {
+    homepage = "https://flang.llvm.org";
+    description = "LLVM Fortran Compiler";
+  };
+}
