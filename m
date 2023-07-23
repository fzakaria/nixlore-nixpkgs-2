From: "Wu Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-ocl: update to 2023.1.0, intel-oneapi-compiler: update to 2023.1.0
Date: Sun, 23 Jul 2023 09:11:42 +0000
Message-ID: <245000.patch.530ea8242d12@nixpkgs.nixlore.dev>
In-Reply-To: <245000@nixpkgs.nixlore.dev>
References: <245000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245000/commits/530ea8242d1251e4c9bd3fdfe5160f00646ba564
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #179342
---
 pkgs/os-specific/linux/intel-ocl/default.nix  | 76 ++++++-------------
 .../linux/intel-oneapi-compiler/default.nix   | 70 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 94 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/os-specific/linux/intel-oneapi-compiler/default.nix

diff --git a/pkgs/os-specific/linux/intel-ocl/default.nix b/pkgs/os-specific/linux/intel-ocl/default.nix
index b1451421d69b..3073356f2989 100644
--- a/pkgs/os-specific/linux/intel-ocl/default.nix
+++ b/pkgs/os-specific/linux/intel-ocl/default.nix
@@ -1,69 +1,37 @@
-{ lib, stdenv, fetchzip, rpmextract, ncurses5, numactl, zlib }:
+{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, ocl-icd, hwloc, zlib, mkl, intel-oneapi-compiler }:
 
 stdenv.mkDerivation rec {
   pname = "intel-ocl";
-  version = "5.0-63503";
+  version = "2023.1.0";
 
-  src = fetchzip {
-    # https://github.com/NixOS/nixpkgs/issues/166886
-    urls = [
-      "https://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip"
-      "http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip"
-      "https://web.archive.org/web/20190526190814/http://registrationcenter-download.intel.com/akdlm/irc_nas/11396/SRB5.0_linux64.zip"
-    ];
-    sha256 = "0qbp63l74s0i80ysh9ya8x7r79xkddbbz4378nms9i7a0kprg9p2";
-    stripRoot = false;
+  # Refer https://aur.archlinux.org/packages/intel-cpu-runtime
+  src = fetchurl {
+    url = "https://apt.repos.intel.com/oneapi/pool/main/intel-oneapi-runtime-opencl-2023.1.0-46305_amd64.deb";
+    hash = "sha256-/nR9WIgjwlXxKZcAKfNuP082Jz25a8zlf5SQwDEBnYg=";
   };
 
-  buildInputs = [ rpmextract ];
-
-  sourceRoot = ".";
+  buildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
 
-  libPath = lib.makeLibraryPath [
+  nativeBuildInputs = [
     stdenv.cc.cc.lib
-    ncurses5
-    numactl
+    ocl-icd
+    hwloc
     zlib
+    mkl
+    intel-oneapi-compiler
   ];
 
-  postUnpack = ''
-    # Extract the RPMs contained within the source ZIP.
-    rpmextract source/intel-opencl-r${version}.x86_64.rpm
-    rpmextract source/intel-opencl-cpu-r${version}.x86_64.rpm
-  '';
-
-  patchPhase = ''
-    runHook prePatch
-
-    # Remove libOpenCL.so, since we use ocl-icd's libOpenCL.so instead and this would cause a clash.
-    rm opt/intel/opencl/libOpenCL.so*
-
-    # Patch shared libraries.
-    for lib in opt/intel/opencl/*.so; do
-      patchelf --set-rpath "${libPath}:$out/lib/intel-ocl" $lib || true
-    done
-
-    runHook postPatch
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    # Create ICD file, which just contains the path of the corresponding shared library.
-    echo "$out/lib/intel-ocl/libintelocl.so" > intel.icd
-
-    runHook postBuild
-  '';
-
+  # replace opt/intel/oneapi/lib/etc/intel64.icd by a new icd file
+  # ocl-icd will provide lib/libOpenCL.so*
   installPhase = ''
-    runHook preInstall
-
-    install -D -m 0755 opt/intel/opencl/*.so* -t $out/lib/intel-ocl
-    install -D -m 0644 opt/intel/opencl/*.{o,rtl,bin} -t $out/lib/intel-ocl
-    install -D -m 0644 opt/intel/opencl/{LICENSE,NOTICES} -t $out/share/doc/intel-ocl
-    install -D -m 0644 intel.icd -t $out/etc/OpenCL/vendors
-
-    runHook postInstall
+    install -d $out/lib
+    cp -r opt/intel/oneapi/lib/intel64 -t $out/lib
+    install -Dm644 opt/intel/oneapi/lib/clbltfnshared.rtl -t $out/lib
+    install -d $out/etc/OpenCL/vendors
+    echo "$out/lib/intel64/libintelocl.so" > $out/etc/OpenCL/vendors/intel64.icd
   '';
 
   dontStrip = true;
diff --git a/pkgs/os-specific/linux/intel-oneapi-compiler/default.nix b/pkgs/os-specific/linux/intel-oneapi-compiler/default.nix
new file mode 100644
index 000000000000..9a9aca62ef7e
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-oneapi-compiler/default.nix
@@ -0,0 +1,70 @@
+{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, level-zero, tbb_2021_8, libffi_3_3, zlib, ocl-icd }:
+
+stdenv.mkDerivation rec {
+  pname = "intel-oneapi-compiler";
+  version = "2023.1.0";
+
+  # Refer:
+  # - https://archlinux.org/packages/extra/x86_64/intel-oneapi-compiler-shared-runtime
+  # - https://archlinux.org/packages/extra/x86_64/intel-oneapi-compiler-dpcpp-cpp-runtime
+  # intel-oneapi-compiler-shared-runtime has some files which need libsycl.so provided by intel-oneapi-compiler-dpcpp-cpp-runtime
+  # intel-oneapi-compiler-dpcpp-cpp-runtime has some files which need many libraries provided by intel-oneapi-compiler-shared-runtime
+  # so they are packaged together
+  srcs = [
+    (fetchurl {
+      url = "https://apt.repos.intel.com/oneapi/pool/main/intel-oneapi-compiler-dpcpp-cpp-runtime-2023.1.0-2023.1.0-46305_amd64.deb";
+      hash = "sha256-0O7Gf+fjs2yMWx0HoXd59zn9L9GIH2sYSBafr/y4VcY=";
+    })
+    (fetchurl {
+      url = "https://apt.repos.intel.com/oneapi/pool/main/intel-oneapi-compiler-dpcpp-cpp-common-2023.1.0-2023.1.0-46305_all.deb";
+      hash = "sha256-nBF7Jd3uaZ0agWKrEBucI77upemj8kCUFO5rvHjWWTs=";
+    })
+    (fetchurl {
+      url = "https://apt.repos.intel.com/oneapi/pool/main/intel-oneapi-compiler-shared-runtime-2023.1.0-2023.1.0-46305_amd64.deb";
+      hash = "sha256-+j9MI/Un8c7XZ/71bAIuJS2u3Qj6t1LsZTmF8XjVCbY=";
+    })
+    (fetchurl {
+      url = "https://apt.repos.intel.com/oneapi/pool/main/intel-oneapi-compiler-shared-common-2023.1.0-2023.1.0-46305_all.deb";
+      hash = "sha256-iU6vE7/oQNL130loXp9bucqCErwsjd+Eityrs4BtuL0=";
+    })
+  ];
+
+  buildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  nativeBuildInputs = [
+    stdenv.cc.cc.lib
+    level-zero
+    tbb_2021_8
+    libffi_3_3
+    zlib
+    ocl-icd
+  ];
+
+  # llvm will provide lib/clang
+  # ocl-icd will provide lib/libOpenCL.so*
+  # ignore eclipse plugins
+  installPhase = ''
+    install -Dm644 opt/intel/oneapi/compiler/2023.1.0/documentation/en/man/common/man1/dpcpp.1 -t $out/share/man/man1
+    install -d $out/share/cmake
+    cp -r opt/intel/oneapi/compiler/2023.1.0/linux/{doc,IntelDPCPP,IntelSYCL} $out/share/cmake
+    install -d $out/include
+    cp -r opt/intel/oneapi/compiler/2023.1.0/linux/{include,compiler/{include,perf_headers/c++}}/* $out/include
+    install -D opt/intel/oneapi/compiler/2023.1.0/linux/bin/* -t $out/bin
+    cp -r opt/intel/oneapi/compiler/2023.1.0/linux/lib $out
+    install -Dm644 opt/intel/oneapi/compiler/2023.1.0/linux/compiler/lib/intel64_lin/* -t $out/lib
+    rm -r $out/lib/clang $out/lib/libOpenCL.so*
+  '';
+
+  dontStrip = true;
+
+  meta = with lib; {
+    description = "Intel oneAPI compiler runtime libraries";
+    homepage = "https://software.intel.com/en-us/articles/opencl-drivers";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ Freed-Wu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52f0e843a448..4f56df1ffa3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27553,6 +27553,8 @@ with pkgs;
 
   intel-ocl = callPackage ../os-specific/linux/intel-ocl { };
 
+  intel-oneapi-compiler = callPackage ../os-specific/linux/intel-oneapi-compiler { };
+
   level-zero = callPackage ../development/libraries/level-zero { };
 
   iomelt = callPackage ../os-specific/linux/iomelt { };
