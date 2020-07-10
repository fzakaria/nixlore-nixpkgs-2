From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] rocm-opencl-runtime: init at 3.5.0
Date: Fri, 10 Jul 2020 18:56:55 +0000
Message-ID: <92892.patch.baa2cae68329@nixpkgs.nixlore.dev>
In-Reply-To: <92892@nixpkgs.nixlore.dev>
References: <92892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92892/commits/baa2cae68329c0485ad0679a83f049667e8aa20d
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rocm-opencl-runtime/default.nix | 92 +++++++++++++++++++
 .../rocm-opencl-runtime/link-comgr.patch      | 12 +++
 pkgs/top-level/all-packages.nix               |  5 +
 3 files changed, 109 insertions(+)
 create mode 100644 pkgs/development/libraries/rocm-opencl-runtime/default.nix
 create mode 100644 pkgs/development/libraries/rocm-opencl-runtime/link-comgr.patch

diff --git a/pkgs/development/libraries/rocm-opencl-runtime/default.nix b/pkgs/development/libraries/rocm-opencl-runtime/default.nix
new file mode 100644
index 000000000000..808f235a5edd
--- /dev/null
+++ b/pkgs/development/libraries/rocm-opencl-runtime/default.nix
@@ -0,0 +1,92 @@
+{ stdenv
+, fetchFromGitHub
+, addOpenGLRunpath
+, cmake
+, rocm-cmake
+, clang
+, clang-unwrapped
+, libGLU
+, libX11
+, lld
+, llvm
+, mesa
+, python2
+, rocclr
+, rocm-comgr
+, rocm-device-libs
+, rocr
+, roct
+}:
+
+let
+  version = "3.5.0";
+  tag = "roc-${version}";
+in stdenv.mkDerivation rec {
+  inherit version;
+
+  pname = "rocm-opencl-runtime";
+
+  src = fetchFromGitHub {
+    owner = "RadeonOpenCompute";
+    repo = "ROCm-OpenCL-Runtime";
+    rev = tag;
+    sha256 = "1wrr6mmn4gf6i0vxp4yqk0ny2wglvj1jfj50il8czjwy0cwmhykk";
+    name = "ROCm-OpenCL-Runtime-${tag}-src";
+  };
+
+  nativeBuildInputs = [ cmake rocm-cmake ];
+
+  buildInputs = [
+    clang
+    clang-unwrapped
+    libGLU
+    libX11
+    lld
+    llvm
+    mesa
+    python2
+    rocclr
+    rocm-comgr
+    rocm-device-libs
+    rocr
+    roct
+  ];
+
+  cmakeFlags = [
+    "-DAMDGPU_TARGET_TRIPLE='amdgcn-amd-amdhsa'"
+    "-DCLANG_OPTIONS_APPEND=-Wno-bitwise-conditional-parentheses"
+    "-DClang_DIR=${clang-unwrapped}/lib/cmake/clang"
+    "-DLIBROCclr_STATIC_DIR=${rocclr}/lib/cmake"
+    "-DLLVM_DIR=${llvm.out}/lib/cmake/llvm"
+    "-DUSE_COMGR_LIBRARY='yes'"
+  ];
+
+  dontStrip = true;
+
+  # - let the rocm-device-libs build find our pre-built clang
+  # - fix the ICD installation path for NixOS
+  # - skip building llvm and rocm-opencl-driver
+  # - fix a clang header path
+  # - explicitly link libamdocl64.so to everything it
+  #   needs from lld, llvm, and clang.
+  # - give oclruntime a dependency on oclrocm. Without this, only
+  #   parallel builds succeed because oclrocm coincidentally finishes
+  #   building before the build of oclruntime starts.
+  postPatch = ''
+    substituteInPlace khronos/icd/loader/linux/icd_linux.c \
+      --replace 'ICD_VENDOR_PATH' '"${addOpenGLRunpath.driverLink}/etc/OpenCL/vendors/"'
+    echo 'add_dependencies(amdocl64 OpenCL)' >> amdocl/CMakeLists.txt
+  '';
+
+  preFixup = ''
+    patchelf --set-rpath "$out/lib" $out/bin/clinfo
+  '';
+
+  meta = with stdenv.lib; {
+    description = "OpenCL runtime for AMD GPUs, part of the ROCm stack";
+    homepage = "https://github.com/RadeonOpenCompute/ROCm-OpenCL-Runtime";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ danieldk ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/rocm-opencl-runtime/link-comgr.patch b/pkgs/development/libraries/rocm-opencl-runtime/link-comgr.patch
new file mode 100644
index 000000000000..570917181e3c
--- /dev/null
+++ b/pkgs/development/libraries/rocm-opencl-runtime/link-comgr.patch
@@ -0,0 +1,12 @@
+diff --exclude '*~' -ruN A/api/opencl/amdocl/CMakeLists.txt C/api/opencl/amdocl/CMakeLists.txt
+--- A/api/opencl/amdocl/CMakeLists.txt	2019-12-31 19:30:48.537701243 -0500
++++ C/api/opencl/amdocl/CMakeLists.txt	2020-01-02 13:03:34.864085580 -0500
+@@ -78,7 +78,7 @@
+   ${ADDITIONAL_LIBRARIES}
+ )
+ if(${USE_COMGR_LIBRARY} MATCHES "yes")
+-  target_link_libraries(amdocl64 oclelf pthread dl ${ROCT_LIBRARIES} ${ROCR_LIBRARIES})
++  target_link_libraries(amdocl64 $<TARGET_OBJECTS:amd_comgr> oclelf pthread dl ${ROCT_LIBRARIES} ${ROCR_LIBRARIES})
+ else()
+   target_link_libraries(amdocl64 opencl_driver oclelf pthread dl ${ROCT_LIBRARIES} ${ROCR_LIBRARIES})
+ endif()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bafdeb2bb52..2f88fa8d4eec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9250,6 +9250,11 @@ in
     device-libs = rocm-device-libs;
   };
 
+  rocm-opencl-runtime = callPackage ../development/libraries/rocm-opencl-runtime {
+    stdenv = overrideCC stdenv llvmPackages_rocm.clang;
+    inherit (llvmPackages_rocm) clang clang-unwrapped lld llvm;
+  };
+
   roct = callPackage ../development/libraries/roct { };
 
   rocr = callPackage ../development/libraries/rocr { };
