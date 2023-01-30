From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/61] rename flashlight to flashlight_0_3
Date: Mon, 30 Jan 2023 10:02:04 +0000
Message-ID: <213532.patch.5598f4264a54@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/5598f4264a54249a17969c36f49bafb50bc1326a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/flashlight/0_3.nix | 64 +++++++++++++++++++
 .../science/math/flashlight/default.nix       | 64 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 65 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/development/libraries/science/math/flashlight/0_3.nix
 delete mode 100644 pkgs/development/libraries/science/math/flashlight/default.nix

diff --git a/pkgs/development/libraries/science/math/flashlight/0_3.nix b/pkgs/development/libraries/science/math/flashlight/0_3.nix
new file mode 100644
index 000000000000..26498ee6b2e4
--- /dev/null
+++ b/pkgs/development/libraries/science/math/flashlight/0_3.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, googletest
+, cereal
+, arrayfire
+, oneDNN
+, mkl
+, mpi
+, cudatoolkit
+, opencl ? null # optional opencl backend. opencl requires special hardware
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flashlight";
+  /*
+  /nix/store/178vvank67pg2ckr5ic5gmdkm3ri72f3-binutils-2.39/bin/ld: ../../../libflashlight.a(ArrayFireTensor.cpp.o): in function
+  `fl::ArrayFireTensor::ArrayFireTensor(af::array&&, unsigned int)':
+  ArrayFireTensor.cpp:(.text+0x1943): undefined reference to `af::array::array(af::array&&)'
+  */
+  #version = "0.4.0";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "flashlight";
+    repo = "flashlight";
+    rev = "v${version}";
+    #sha256 = "sha256-1RgEBA59SydmwSoNlkaO5lwAwcHlgzI4viSkji8I1U8="; # 0.4.0
+    sha256 = "sha256-wyMvpL9M7jv2B3K3NYGkgEM31nAPLdT7O955Xf8V3mI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    pkg-config
+    googletest
+    cereal
+    arrayfire
+    oneDNN
+    mkl
+    mpi
+    cudatoolkit
+    opencl
+  ];
+
+  # workaround for https://github.com/NixOS/nixpkgs/issues/213585
+  # cmake would replace "/opt" with "/var/empty" in
+  # https://github.com/flashlight/flashlight/blob/a97cf69db1a2d8a10b61dbf7f900ed3804525e77/flashlight/fl/tensor/backend/jit/CMakeLists.txt#L7
+  preConfigure = ''
+    fixCmakeFiles() { return; }
+  '';
+
+  meta = {
+    homepage = "https://github.com/flashlight/wav2letter";
+    description = "A C++ standalone library for machine learning";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ milahu ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
deleted file mode 100644
index 26498ee6b2e4..000000000000
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, googletest
-, cereal
-, arrayfire
-, oneDNN
-, mkl
-, mpi
-, cudatoolkit
-, opencl ? null # optional opencl backend. opencl requires special hardware
-}:
-
-stdenv.mkDerivation rec {
-  pname = "flashlight";
-  /*
-  /nix/store/178vvank67pg2ckr5ic5gmdkm3ri72f3-binutils-2.39/bin/ld: ../../../libflashlight.a(ArrayFireTensor.cpp.o): in function
-  `fl::ArrayFireTensor::ArrayFireTensor(af::array&&, unsigned int)':
-  ArrayFireTensor.cpp:(.text+0x1943): undefined reference to `af::array::array(af::array&&)'
-  */
-  #version = "0.4.0";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "flashlight";
-    repo = "flashlight";
-    rev = "v${version}";
-    #sha256 = "sha256-1RgEBA59SydmwSoNlkaO5lwAwcHlgzI4viSkji8I1U8="; # 0.4.0
-    sha256 = "sha256-wyMvpL9M7jv2B3K3NYGkgEM31nAPLdT7O955Xf8V3mI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    pkg-config
-    googletest
-    cereal
-    arrayfire
-    oneDNN
-    mkl
-    mpi
-    cudatoolkit
-    opencl
-  ];
-
-  # workaround for https://github.com/NixOS/nixpkgs/issues/213585
-  # cmake would replace "/opt" with "/var/empty" in
-  # https://github.com/flashlight/flashlight/blob/a97cf69db1a2d8a10b61dbf7f900ed3804525e77/flashlight/fl/tensor/backend/jit/CMakeLists.txt#L7
-  preConfigure = ''
-    fixCmakeFiles() { return; }
-  '';
-
-  meta = {
-    homepage = "https://github.com/flashlight/wav2letter";
-    description = "A C++ standalone library for machine learning";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ milahu ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbcba6546213..546dd6a3bb75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7140,7 +7140,7 @@ with pkgs;
 
   flashbench = callPackage ../os-specific/linux/flashbench { };
 
-  flashlight = callPackage ../development/libraries/science/math/flashlight { };
+  flashlight_0_3 = callPackage ../development/libraries/science/math/flashlight/0_3.nix { };
 
   flatpak = callPackage ../development/libraries/flatpak { };
 
