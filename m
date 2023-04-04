From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mozart: use llvmPackages_8 instead of llvmPackages_5
Date: Tue, 04 Apr 2023 11:34:52 +0000
Message-ID: <224639.patch.acd90cdb0716@nixpkgs.nixlore.dev>
In-Reply-To: <224639@nixpkgs.nixlore.dev>
References: <224639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224639/commits/acd90cdb0716e1d7bbee72d35120f23310bf2069
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following issue #44372 logic, we want to get rid of older LLVMs.
---
 pkgs/development/compilers/mozart/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
index b901e7c34891..fb47000ea080 100644
--- a/pkgs/development/compilers/mozart/default.nix
+++ b/pkgs/development/compilers/mozart/default.nix
@@ -7,7 +7,7 @@
 , boost169
 , pinnedBoost ? boost169
 , llvmPackages
-, llvmPackages_5
+, llvmPackages_8
 , gmp
 , emacs
 , jre_headless
@@ -50,7 +50,7 @@ in stdenv.mkDerivation rec {
     "-DCMAKE_C_COMPILER=${llvmPackages.clang}/bin/clang"
     "-DBoost_USE_STATIC_LIBS=OFF"
     "-DMOZART_BOOST_USE_STATIC_LIBS=OFF"
-    "-DCMAKE_PROGRAM_PATH=${llvmPackages_5.clang}/bin"
+    "-DCMAKE_PROGRAM_PATH=${llvmPackages_8.clang}/bin"
     # Rationale: Nix's cc-wrapper needs to see a compile flag (like -c) to
     # infer that it is not a linking call, and stop trashing the command line
     # with linker flags.
@@ -71,9 +71,9 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     pinnedBoost
-    llvmPackages_5.llvm
-    llvmPackages_5.clang
-    llvmPackages_5.clang-unwrapped
+    llvmPackages_8.llvm
+    llvmPackages_8.clang
+    llvmPackages_8.clang-unwrapped
     gmp
     emacs
     jre_headless
