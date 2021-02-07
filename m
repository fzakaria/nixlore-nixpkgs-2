From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] python.pkgs.fenics: remove unneeded export of CMAKE_PREFIX_PATH
Date: Sun, 07 Feb 2021 04:40:54 +0000
Message-ID: <112262.patch.64f0f993e2d2@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/64f0f993e2d24e2957908e2ef30e8a590574f797
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be unneeded, but I am not sure. I built this package
twice, once with and once without `CMAKE_PREFIX_PATH` set, and it
built fine both times.
---
 pkgs/development/python-modules/fenics/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
index 2d9f0744efc0..47cd04d9871c 100644
--- a/pkgs/development/python-modules/fenics/default.nix
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -30,7 +30,6 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
   preConfigure = ''
-    export CMAKE_PREFIX_PATH=${pybind11}/share/cmake/pybind11:$CMAKE_PREFIX_PATH
     substituteInPlace setup.py --replace "pybind11==2.2.4" "pybind11"
     substituteInPlace dolfin/jit/jit.py \
       --replace 'pkgconfig.exists("dolfin")' 'pkgconfig.exists("${dolfin}/lib/pkgconfig/dolfin.pc")' \
