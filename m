From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ledger: add option to build with gpgme support
Date: Wed, 08 Feb 2023 11:39:45 +0000
Message-ID: <215289.patch.d1d75855afd0@nixpkgs.nixlore.dev>
In-Reply-To: <215289@nixpkgs.nixlore.dev>
References: <215289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215289/commits/d1d75855afd0b7360f7c876db786d0035269aec0
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/ledger/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
index 4a7e66f660c9..181c627f238c 100644
--- a/pkgs/applications/office/ledger/default.nix
+++ b/pkgs/applications/office/ledger/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, lib, fetchFromGitHub, cmake, boost, gmp, mpfr, libedit, python3
-, installShellFiles, texinfo, gnused, usePython ? false }:
+{ stdenv, lib, fetchFromGitHub, cmake, boost, gmp, mpfr, libedit, python3, gpgme
+, installShellFiles, texinfo, gnused, usePython ? false, gpgmeSupport ? false }:
 
 stdenv.mkDerivation rec {
   pname = "ledger";
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gmp mpfr libedit gnused
+  ] ++ lib.optionals gpgmeSupport [
+    gpgme
   ] ++ (if usePython
         then [ python3 (boost.override { enablePython = true; python = python3; }) ]
         else [ boost ]);
@@ -26,6 +28,7 @@ stdenv.mkDerivation rec {
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DBUILD_DOCS:BOOL=ON"
     "-DUSE_PYTHON:BOOL=${if usePython then "ON" else "OFF"}"
+    "-DUSE_GPGME:BOOL=${if gpgmeSupport then "ON" else "OFF"}"
   ];
 
   # by default, it will query the python interpreter for it's sitepackages location
