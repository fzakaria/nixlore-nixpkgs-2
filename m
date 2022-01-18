From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcxx: hardcode full path to <version>
Date: Tue, 18 Jan 2022 15:22:21 +0000
Message-ID: <155489.patch.1896f7d2f3e1@nixpkgs.nixlore.dev>
In-Reply-To: <155489@nixpkgs.nixlore.dev>
References: <155489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155489/commits/1896f7d2f3e1a280583b78c3f260aaa87cc783ab
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/11/libcxx/default.nix  | 6 ++++++
 pkgs/development/compilers/llvm/12/libcxx/default.nix  | 6 ++++++
 pkgs/development/compilers/llvm/13/libcxx/default.nix  | 6 ++++++
 pkgs/development/compilers/llvm/git/libcxx/default.nix | 6 ++++++
 4 files changed, 24 insertions(+)

diff --git a/pkgs/development/compilers/llvm/11/libcxx/default.nix b/pkgs/development/compilers/llvm/11/libcxx/default.nix
index 9aa49c9a009e..72a85139ca52 100644
--- a/pkgs/development/compilers/llvm/11/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/11/libcxx/default.nix
@@ -67,6 +67,12 @@ stdenv.mkDerivation {
       stdenv.hostPlatform != stdenv.buildPlatform
     ) "-DCMAKE_SYSTEM_VERSION=20.1.0";
 
+  # https://github.com/NixOS/nixpkgs/issues/155458
+  postFixup = ''
+    find "''${!outputInclude}/include/c++/v1" -type f \
+      -exec sed -i {} -e "s|^#include <version>$|#include \"''${!outputInclude}/include/c++/v1/version\"|" \;
+  '';
+
   passthru = {
     isLLVM = true;
   };
diff --git a/pkgs/development/compilers/llvm/12/libcxx/default.nix b/pkgs/development/compilers/llvm/12/libcxx/default.nix
index 30dc3f4f206c..071d6cccf13c 100644
--- a/pkgs/development/compilers/llvm/12/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/12/libcxx/default.nix
@@ -48,6 +48,12 @@ stdenv.mkDerivation {
       "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
     ] ++ lib.optional (!enableShared) "-DLIBCXX_ENABLE_SHARED=OFF";
 
+  # https://github.com/NixOS/nixpkgs/issues/155458
+  postFixup = ''
+    find "''${!outputInclude}/include/c++/v1" -type f \
+      -exec sed -i {} -e "s|^#include <version>$|#include \"''${!outputInclude}/include/c++/v1/version\"|" \;
+  '';
+
   passthru = {
     isLLVM = true;
   };
diff --git a/pkgs/development/compilers/llvm/13/libcxx/default.nix b/pkgs/development/compilers/llvm/13/libcxx/default.nix
index ddf51d9a2fa4..bb357eae939d 100644
--- a/pkgs/development/compilers/llvm/13/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/13/libcxx/default.nix
@@ -61,6 +61,12 @@ stdenv.mkDerivation rec {
     popd
   '';
 
+  # https://github.com/NixOS/nixpkgs/issues/155458
+  postFixup = ''
+    find "''${!outputInclude}/include/c++/v1" -type f \
+      -exec sed -i {} -e "s|^#include <version>$|#include \"''${!outputInclude}/include/c++/v1/version\"|" \;
+  '';
+
   passthru = {
     isLLVM = true;
   };
diff --git a/pkgs/development/compilers/llvm/git/libcxx/default.nix b/pkgs/development/compilers/llvm/git/libcxx/default.nix
index bedfd5afee15..78e66e520796 100644
--- a/pkgs/development/compilers/llvm/git/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/git/libcxx/default.nix
@@ -61,6 +61,12 @@ stdenv.mkDerivation rec {
     popd
   '';
 
+  # https://github.com/NixOS/nixpkgs/issues/155458
+  postFixup = ''
+    find "''${!outputInclude}/include/c++/v1" -type f \
+      -exec sed -i {} -e "s|^#include <version>$|#include \"''${!outputInclude}/include/c++/v1/version\"|" \;
+  '';
+
   passthru = {
     isLLVM = true;
   };
