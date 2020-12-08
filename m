From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llfuse: 1.3.6 -> 1.3.8-2020-12-04
Date: Tue, 08 Dec 2020 09:07:48 +0000
Message-ID: <106337.patch.987283752393@nixpkgs.nixlore.dev>
In-Reply-To: <106337@nixpkgs.nixlore.dev>
References: <106337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106337/commits/98728375239328a806363681595177f24252d7b2
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions of pytest break llfuse.
This was fixed upstream in https://github.com/allure-framework/allure-python/issues/381
but is not released yet.

Update llfuse to upstream rather than downgrading pytest dependency.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../python-modules/llfuse/default.nix         | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/llfuse/default.nix b/pkgs/development/python-modules/llfuse/default.nix
index e74a38a96e8f..4f2cb4483e1f 100644
--- a/pkgs/development/python-modules/llfuse/default.nix
+++ b/pkgs/development/python-modules/llfuse/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, fetchpatch, buildPythonPackage, pkgconfig, pytest_5, fuse, attr, which
-, contextlib2, osxfuse
+{ stdenv, fetchFromGitHub, buildPythonPackage, pkgconfig, pytest, fuse, attr, which
+, contextlib2, osxfuse, cython
 }:
 
 let
@@ -8,34 +8,30 @@ in
 
 buildPythonPackage rec {
   pname = "llfuse";
-  version = "1.3.6";
+  version = "1.3.8-2020-12-04";  # recent fixes to support pytest >6.0
 
-  src = fetchurl {
-    url = "mirror://pypi/l/llfuse/${pname}-${version}.tar.bz2";
-    sha256 = "1j9fzxpgmb4rxxyl9jcf84zvznhgi3hnh4hg5vb0qaslxkvng8ii";
+  src = fetchFromGitHub {
+    owner = "python-llfuse";
+    repo = "python-llfuse";
+    rev = "af24c5ba8d82b1f8a8144bbca2fad955ba1e12c8";
+    sha256 = "1v3fx7vyi5nqqsidj4b2as7wjhgpc79jy1ybdgc092z6qxviv3lb";
   };
 
-  patches = [
-    # https://github.com/python-llfuse/python-llfuse/pull/23 (2 commits)
-    (fetchpatch {
-      url = "https://github.com/python-llfuse/python-llfuse/commit/7579b0e626da1a7882b13caedcdbd4a834702e94.diff";
-      sha256 = "0vpybj4k222h20lyn0q7hz86ziqlapqs5701cknw8d11jakbhhb0";
-    })
-    (fetchpatch {
-      url = "https://github.com/python-llfuse/python-llfuse/commit/438c00ab9e10d6c485bb054211c01b7f8524a736.diff";
-      sha256 = "1zhb05b7k3c9mjqshy9in8yzpbihy7f33x1myq5kdjip1k50cwrn";
-    })
-  ];
-
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig cython ];
   buildInputs =
     optionals stdenv.isLinux [ fuse ]
     ++ optionals stdenv.isDarwin [ osxfuse ];
-  checkInputs = [ pytest_5 which ] ++
+  checkInputs = [ pytest which ] ++
     optionals stdenv.isLinux [ attr ];
 
   propagatedBuildInputs = [ contextlib2 ];
 
+  buildPhase = ''
+    python setup.py build_cython
+    python setup.py build_ext --inplace
+    python setup.py bdist_wheel
+  '';
+
   checkPhase = ''
     py.test -k "not test_listdir" ${optionalString stdenv.isDarwin ''-m "not uses_fuse"''}
   '';
