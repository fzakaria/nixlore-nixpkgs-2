From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_14.mlir: init
Date: Sat, 12 Mar 2022 18:08:14 +0000
Message-ID: <163878.patch.2cfb66453be2@nixpkgs.nixlore.dev>
In-Reply-To: <163878@nixpkgs.nixlore.dev>
References: <163878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163878/commits/2cfb66453be25ba03efbf72216fb28a5f1b7dff1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/llvm/14/default.nix |  4 +
 .../compilers/llvm/14/mlir/default.nix        | 88 +++++++++++++++++++
 .../llvm/14/mlir/gnu-install-dirs.patch       | 14 +++
 3 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/14/mlir/default.nix
 create mode 100644 pkgs/development/compilers/llvm/14/mlir/gnu-install-dirs.patch

diff --git a/pkgs/development/compilers/llvm/14/default.nix b/pkgs/development/compilers/llvm/14/default.nix
index 3a1ba402ef67..e97a8b9229e7 100644
--- a/pkgs/development/compilers/llvm/14/default.nix
+++ b/pkgs/development/compilers/llvm/14/default.nix
@@ -130,6 +130,10 @@ let
       inherit (darwin.apple_sdk.frameworks) Foundation Carbon Cocoa;
     };
 
+    mlir = callPackage ./mlir {
+      inherit llvm_meta;
+    };
+
     # Below, is the LLVM bootstrapping logic. It handles building a
     # fully LLVM toolchain from scratch. No GCC toolchain should be
     # pulled in. As a consequence, it is very quick to build different
diff --git a/pkgs/development/compilers/llvm/14/mlir/default.nix b/pkgs/development/compilers/llvm/14/mlir/default.nix
new file mode 100644
index 000000000000..819e7fc8a4c3
--- /dev/null
+++ b/pkgs/development/compilers/llvm/14/mlir/default.nix
@@ -0,0 +1,88 @@
+{ lib, stdenv, llvm_meta
+, monorepoSrc, runCommand
+, cmake
+, libllvm
+, version
+
+# TODO: python bindings
+# TODO: ROCm, CUDA ?
+# TODO: Tests (unit+lit), not integration
+, enableRunners ? stdenv.hostPlatform == stdenv.buildPlatform
+, enableVulkan ? enableRunners
+, vulkan-headers
+, vulkan-loader
+}:
+
+let
+  # List of runners to build, native-only
+  runners = lib.optionals enableRunners ([
+    "cpu-runner" "spirv-cpu-runner"
+  ] ++ lib.optional enableVulkan "vulkan-runner");
+  # List of binaries to build + install
+  # LLVM_{BUILD,INSTALL}_UTILS=ON doesn't seem to work
+  bins = map (n: "mlir-" + n) (runners ++ [
+    "linalg-ods-yaml-gen" "tblgen" # needed for cross
+    "lsp-server" "opt" "pdll" "reduce" "translate" # misc utilities
+  ]);
+in
+stdenv.mkDerivation rec {
+  pname = "mlir";
+  inherit version;
+
+  src = runCommand "${pname}-src-${version}" {} ''
+    mkdir -p "$out"
+    cp -r ${monorepoSrc}/cmake "$out"
+    cp -r ${monorepoSrc}/${pname} "$out"
+  '';
+
+  sourceRoot = "${src.name}/${pname}";
+
+  patches = [
+    ./gnu-install-dirs.patch
+  ];
+
+  outputs = [ "out" "lib" "dev" ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libllvm ]
+    ++ lib.optionals enableVulkan [ vulkan-headers vulkan-loader ];
+
+  cmakeFlags = [
+    # Documentation suggests packagers may wish to disable, do so until needed
+    "-DMLIR_INSTALL_AGGREGATE_OBJECTS=OFF"
+  ] ++ lib.optionals enableRunners ([
+    "-DMLIR_ENABLE_SPIRV_CPU_RUNNER=ON"
+  ] ++ lib.optional enableVulkan "-DMLIR_ENABLE_VULKAN_RUNNER=ON");
+
+  # Patch around check for being built native (maybe because not built w/LLVM?)
+  postPatch = lib.optionalString enableRunners ''
+    for x in **/CMakeLists.txt; do
+      substituteInPlace "$x" --replace 'if(TARGET ''${LLVM_NATIVE_ARCH})' 'if (1)'
+    done
+  '';
+
+  postBuild = ''
+    make ${lib.concatStringsSep " " bins} -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES
+  '';
+
+  postInstall = ''
+    install -Dm755 -t $out/bin ${lib.concatMapStringsSep " " (x: "bin/${x}") bins}
+
+    mkdir -p $out/share/vim-plugins/
+    cp -r ../utils/vim $out/share/vim-plugins/mlir
+    install -Dt $out/share/emacs/site-lisp ../utils/emacs/mlir-mode.el
+  '';
+
+  meta = llvm_meta // {
+    homepage = "https://mlir.llvm.org";
+    description = "Multi-Level Intermediate Representation";
+    longDescription = ''
+      The MLIR project is a novel approach to building reusable and extensible
+      compiler infrastructure.
+      MLIR aims to address software fragmentation, improve compilation for
+      heterogeneous hardware, significantly reduce the cost of building domain
+      specific compilers, and aid in connecting existing compilers together.
+    '';
+  };
+}
+
diff --git a/pkgs/development/compilers/llvm/14/mlir/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/14/mlir/gnu-install-dirs.patch
new file mode 100644
index 000000000000..a6892ddfc62f
--- /dev/null
+++ b/pkgs/development/compilers/llvm/14/mlir/gnu-install-dirs.patch
@@ -0,0 +1,14 @@
+diff --git a/cmake/modules/AddMLIR.cmake b/cmake/modules/AddMLIR.cmake
+--- a/cmake/modules/AddMLIR.cmake
++++ b/cmake/modules/AddMLIR.cmake
+@@ -363,8 +363,8 @@ function(add_mlir_library_install name)
+   install(TARGETS ${name}
+     COMPONENT ${name}
+     ${export_to_mlirtargets}
+-    LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
+-    ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX}
++    LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
++    ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
+     RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
+     # Note that CMake will create a directory like:
+     #   objects-${CMAKE_BUILD_TYPE}/obj.LibName
