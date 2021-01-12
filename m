From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ispc: 1.13.0 -> 1.15.0
Date: Tue, 12 Jan 2021 13:12:36 +0000
Message-ID: <109113.patch.bfc0e25fa885@nixpkgs.nixlore.dev>
In-Reply-To: <109113@nixpkgs.nixlore.dev>
References: <109113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109113/commits/bfc0e25fa885713a9994f798735901f1baa34790
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ispc/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
index 01e1eaca6e1d..ae8248ee873a 100644
--- a/pkgs/development/compilers/ispc/default.nix
+++ b/pkgs/development/compilers/ispc/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub
+{ stdenv, fetchFromGitHub, fetchpatch
 , cmake, which, m4, python3, bison, flex, llvmPackages
 
   # the default test target is sse4, but that is not supported by all Hydra agents
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname   = "ispc";
-  version = "1.13.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner  = pname;
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "1l74xkpwwxc38k2ngg7mpvswziiy91yxslgfad6688hh1n5jvayd";
+    sha256 = "sha256-W285n/0ehVNxcIASCMEvUUJQXJGm3sKl0jdf+ua4C+A=";
   };
 
   nativeBuildInputs = [ cmake which m4 bison flex python3 ];
@@ -22,7 +22,12 @@ stdenv.mkDerivation rec {
     llvm llvmPackages.clang-unwrapped
   ];
 
+
   postPatch = ''
+    # clang is not installed into the LLVM prefix in NixOS
+    # FIXME: in the next release LLVMConfig.cmake will be called FindLLVM.cmake
+    sed -i -e 's!NO_DEFAULT_PATH!!' cmake/LLVMConfig.cmake
+
     substituteInPlace CMakeLists.txt \
       --replace curses ncurses
     substituteInPlace cmake/GenerateBuiltins.cmake \
