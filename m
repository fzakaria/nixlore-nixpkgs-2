From: "Miao, ZhiCheng" <miao@superfluid.finance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python.pkgs.shiboken2: bugfix
Date: Tue, 27 Dec 2022 11:19:03 +0000
Message-ID: <207957.patch.60bef56ed590@nixpkgs.nixlore.dev>
In-Reply-To: <207957@nixpkgs.nixlore.dev>
References: <207957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207957/commits/60bef56ed590ce983547111000f63491cbb1062b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building python.pkgs.shiboken2 fails for python version older than 3.9,
due to crypt.h header issue related to older glibc (#202262).

The fix is to use libxrypto for these older python versions.

(cherry picked from commit e8077752b0bc1011602ab2edf276f27046cba738)
---
 .../python-modules/shiboken2/default.nix      | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken2/default.nix b/pkgs/development/python-modules/shiboken2/default.nix
index c4210cfeda2e..53ea30ca6823 100644
--- a/pkgs/development/python-modules/shiboken2/default.nix
+++ b/pkgs/development/python-modules/shiboken2/default.nix
@@ -1,5 +1,12 @@
-{ python, lib, stdenv, pyside2
-, cmake, qt5, llvmPackages }:
+{ python
+, lib
+, stdenv
+, pyside2
+, cmake
+, qt5
+, libxcrypt
+, llvmPackages
+}:
 
 stdenv.mkDerivation {
   pname = "shiboken2";
@@ -17,7 +24,18 @@ stdenv.mkDerivation {
   CLANG_INSTALL_DIR = llvmPackages.libclang.out;
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ llvmPackages.libclang python python.pkgs.setuptools qt5.qtbase qt5.qtxmlpatterns ];
+
+  buildInputs = [
+    llvmPackages.libclang
+    python
+    python.pkgs.setuptools
+    qt5.qtbase
+    qt5.qtxmlpatterns
+  ] ++ (lib.optionals (python.pythonOlder "3.9") [
+    # see similar issue: 202262
+    # libxcrypt is required for crypt.h for building older python modules
+    libxcrypt
+  ]);
 
   cmakeFlags = [
     "-DBUILD_TESTS=OFF"
