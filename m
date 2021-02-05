From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmsxx: 2020-08-04 -> 2020-12-18
Date: Fri, 05 Feb 2021 00:06:18 +0000
Message-ID: <111976.patch.c20b92e21f70@nixpkgs.nixlore.dev>
In-Reply-To: <111976@nixpkgs.nixlore.dev>
References: <111976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111976/commits/c20b92e21f70cbf47ebd9e756c9c3cd8ac1a5177
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kmsxx/default.nix | 30 ++++++++++++++------
 pkgs/top-level/python-packages.nix           |  6 ++--
 2 files changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
index 65dce915f144..901d856bc530 100644
--- a/pkgs/development/libraries/kmsxx/default.nix
+++ b/pkgs/development/libraries/kmsxx/default.nix
@@ -1,22 +1,36 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libdrm
-, withPython ? false, python }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, fmt
+, pkg-config
+, libdrm
+, libevdev
+, withPython ? false
+, python
+, pybind11
+, ninja
+, git
+, cmake
+}:
 
 stdenv.mkDerivation {
   pname = "kmsxx";
-  version = "2020-08-04";
+  version = "2020-12-18";
 
   src = fetchFromGitHub {
     owner = "tomba";
     repo = "kmsxx";
     fetchSubmodules = true;
-    rev = "38bee3092f2d477f1baebfcae464f888d3d04bbe";
-    sha256 = "0xz4m9bk0naawxwpx5cy1j3cm6c8c9m5y551csk88y88x1g0z0xh";
+    rev = "b12aab5d4bb45e77934d9838576a817bc8defe4b";
+    sha256 = "0wni7iymf8mj6vymr092l9zq4b73lbm99ad45i5ihcl9y3y4rk2x";
   };
 
-  cmakeFlags = lib.optional (!withPython) "-DKMSXX_ENABLE_PYTHON=OFF";
+  mesonFlags = lib.optional (!withPython) "-Dpykms=disabled";
 
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ libdrm python ];
+  # meson uses CMake to find pybind11, it can't seem to find pybind11 otherwise
+  nativeBuildInputs = [ meson ninja pkg-config pybind11 git cmake ];
+  buildInputs = [ libdrm fmt libevdev python  ];
 
   meta = with lib; {
     description = "C++11 library, utilities and python bindings for Linux kernel mode setting";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 11493f7f8c14..5b75213c5989 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3504,9 +3504,9 @@ in {
 
   kmapper = callPackage ../development/python-modules/kmapper { };
 
-  kmsxx = toPythonModule ((callPackage ../development/libraries/kmsxx {
-    inherit (pkgs.kmsxx) stdenv;
-    inherit (pkgs) pkg-config;
+  kmsxx = toPythonModule ((pkgs.callPackage ../development/libraries/kmsxx {
+    inherit python;
+    inherit (python.pkgs) pybind11;
     withPython = true;
   }).overrideAttrs (oldAttrs: { name = "${python.libPrefix}-${pkgs.kmsxx.name}"; }));
 
