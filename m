From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] osl: 1.10.9 -> 1.11.14.2
Date: Sun, 04 Jul 2021 15:37:26 +0000
Message-ID: <129248.patch.71d8de809316@nixpkgs.nixlore.dev>
In-Reply-To: <129248@nixpkgs.nixlore.dev>
References: <129248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129248/commits/71d8de809316d388098b2331f25b9df7b7a5b001
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/osl/default.nix | 30 ++++++++++++++--------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/osl/default.nix b/pkgs/development/compilers/osl/default.nix
index 100676448131..8549e49f30c0 100644
--- a/pkgs/development/compilers/osl/default.nix
+++ b/pkgs/development/compilers/osl/default.nix
@@ -1,34 +1,44 @@
 { clangStdenv, lib, fetchFromGitHub, cmake, zlib, openexr,
-openimageio, llvm, boost165, flex, bison, partio, pugixml,
-util-linux, python
+openimageio2, llvmPackages, boost165, flex, bison, partio, pugixml,
+util-linux, python3
 }:
 
 let boost_static = boost165.override { enableStatic = true; };
 in clangStdenv.mkDerivation rec {
   # In theory this could use GCC + Clang rather than just Clang,
   # but https://github.com/NixOS/nixpkgs/issues/29877 stops this
-  name = "openshadinglanguage-${version}";
-  version = "1.10.9";
+  pname = "openshadinglanguage";
+  version = "1.11.14.2";
 
   src = fetchFromGitHub {
     owner = "imageworks";
     repo = "OpenShadingLanguage";
-    rev = "Release-1.10.9";
-    sha256 = "1dwf10f2fpxc55pymwkapql20nc462mq61hv21c527994c2qp1ll";
+    rev = "Release-${version}";
+    sha256 = "1giy847b981jv2vlcl6ra5c5clrqsv26ma7qr4w6sagjxly0wxi5";
   };
 
   cmakeFlags = [ "-DUSE_BOOST_WAVE=ON" "-DENABLERTTI=ON" ];
 
-  preConfigure = "patchShebangs src/liboslexec/serialize-bc.bash ";
+  preConfigure = ''
+    patchShebangs src/liboslexec/serialize-bc.bash
 
-  nativeBuildInputs = [ cmake boost_static flex bison];
+    # Remove fixed llvm path (which is autodetected as llvm.dev...)
+    sed 's,[$]{LLVM_DIRECTORY}/bin/,,' -i src/liboslexec/CMakeLists.txt src/cmake/cuda_macros.cmake
+  '';
+
+  nativeBuildInputs = [
+    cmake boost_static flex bison
+    python3.pkgs.pybind11
+  ];
   buildInputs = [
-     zlib openexr openimageio llvm
+    zlib openexr openimageio2
+    llvmPackages.llvm llvmPackages.clang-unwrapped
      partio pugixml
      util-linux # needed just for hexdump
-     python # CMake doesn't check this?
+     python3 # CMake doesn't check this?
   ];
   # TODO: How important is partio? CMake doesn't seem to find it
+
   meta = with lib; {
     description = "Advanced shading language for production GI renderers";
     homepage = "http://opensource.imageworks.com/?p=osl";
