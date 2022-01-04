From: "Kevin Mehall" <km@kevinmehall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vigra: python2 -> python3
Date: Tue, 04 Jan 2022 21:42:43 +0000
Message-ID: <153516.patch.553dd9fbb81c@nixpkgs.nixlore.dev>
In-Reply-To: <153516@nixpkgs.nixlore.dev>
References: <153516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153516/commits/553dd9fbb81cdc03e2d497acf7e12e165127a5d1
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation already doesn't build vigra's python bindings; the only
use of python is the `bin/vigra-config` script that dependent packages
can use to get compiler flags. I confirmed that this script works
correctly on python3. Without building the python bindings, the numpy
dependency is not used, so was removed.

A `diff` between the old and new output directories shows that the only
changes are in `bin/vigra-config`: the `#!` path to python and the
absolute paths to the output directory that would change on any rebuild.
---
 pkgs/development/libraries/vigra/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index d6d43e6a1fb3..99bd2657e19b 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -12,13 +12,9 @@
 , libpng
 , libtiff
 , openexr
-, python2Packages
+, python3
 }:
 
-let
-  inherit (python2Packages) python numpy;
-  # Might want to use `python2.withPackages(ps: [ps.numpy]);` here...
-in
 stdenv.mkDerivation rec {
   pname = "vigra";
   version = "1.11.1";
@@ -50,13 +46,10 @@ stdenv.mkDerivation rec {
     libjpeg
     libpng
     libtiff
-    numpy
     openexr
-    python
+    python3
   ];
 
-  preConfigure = "cmakeFlags+=\" -DVIGRANUMPY_INSTALL_DIR=$out/lib/${python.libPrefix}/site-packages\"";
-
   cmakeFlags = [ "-DWITH_OPENEXR=1" ]
     ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-linux")
     [ "-DCMAKE_CXX_FLAGS=-fPIC" "-DCMAKE_C_FLAGS=-fPIC" ];
