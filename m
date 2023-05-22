From: "SaltyKitkat" <56984513+SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PythonPackages.taichi: init at 1.6.0
Date: Mon, 22 May 2023 07:18:25 +0000
Message-ID: <233365.patch.ddf893a20f1f@nixpkgs.nixlore.dev>
In-Reply-To: <233365@nixpkgs.nixlore.dev>
References: <233365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233365/commits/ddf893a20f1fae59eeec775d9feef1124e7aec70
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/taichi/default.nix         | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/taichi/default.nix

diff --git a/pkgs/development/python-modules/taichi/default.nix b/pkgs/development/python-modules/taichi/default.nix
new file mode 100644
index 000000000000..0f643b102796
--- /dev/null
+++ b/pkgs/development/python-modules/taichi/default.nix
@@ -0,0 +1,81 @@
+{ lib
+, fetchFromGitHub
+, llvmPackages_14
+, cmake
+, ninja
+, numpy
+, pybind11
+, scikit-build
+, setuptools
+, wheel
+, git
+, libX11
+, libXrandr
+, libXinerama
+, libXcursor
+, libXi
+, libGL
+}:
+
+let
+  llvmPackages = llvmPackages_14;
+  stdenv = llvmPackages.stdenv;
+  libllvm = llvmPackages.libllvm;
+in
+stdenv.mkDerivation rec {
+  pname = "taichi";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "taichi-dev";
+    repo = "taichi";
+    rev = "v${version}";
+    hash = "sha256-xZGAOUaCG7kVDUM0Askqb5FQc286EFP3pmP4IKSnduc=";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+  };
+
+  stricDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    numpy
+    pybind11
+    scikit-build
+    setuptools
+    wheel
+    git
+  ];
+
+  buildInputs = [
+    libllvm
+    libX11
+    libXrandr
+    libXinerama
+    libXcursor
+    libXi
+    libGL
+  ];
+
+  # See https://github.com/NixOS/nixpkgs/issues/144170
+  postPatch = ''
+    substituteInPlace \
+      external/SPIRV-Headers/SPIRV-Headers.pc.in \
+      external/SPIRV-Cross/pkg-config/spirv-cross-c-shared.pc.in \
+      external/SPIRV-Tools/cmake/SPIRV-Tools.pc.in \
+      external/SPIRV-Tools/cmake/SPIRV-Tools-shared.pc.in \
+      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@  \
+      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
+  '';
+
+  propagatedBuildInputs = [];
+
+  meta = with lib; {
+    description = "Productive & portable high-performance programming in Python";
+    homepage = "https://github.com/taichi-dev/taichi";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebccdd17911c..0a1a24226e19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11765,6 +11765,8 @@ self: super: with self; {
 
   tahoma-api = callPackage ../development/python-modules/tahoma-api { };
 
+  taichi = toPythonModule(callPackage ../development/python-modules/taichi { });
+
   tailer = callPackage ../development/python-modules/tailer { };
 
   tailscale = callPackage ../development/python-modules/tailscale { };
