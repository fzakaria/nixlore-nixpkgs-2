From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pythonPackages.pypugjs: 5.9.7 -> 5.9.8
Date: Sat, 05 Dec 2020 00:48:58 +0000
Message-ID: <105935.patch.16666a717718@nixpkgs.nixlore.dev>
In-Reply-To: <105935@nixpkgs.nixlore.dev>
References: <105935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105935/commits/16666a717718bbc64d486d387fe48602f7486c0f
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pypugjs/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pypugjs/default.nix b/pkgs/development/python-modules/pypugjs/default.nix
index 9e4e5d1c9935..e6bf3b9211af 100644
--- a/pkgs/development/python-modules/pypugjs/default.nix
+++ b/pkgs/development/python-modules/pypugjs/default.nix
@@ -1,17 +1,13 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, fetchpatch, six, chardet, nose
+{ stdenv, buildPythonPackage, fetchPypi, fetchpatch, six, chardet, nose
 , django, jinja2, tornado, pyramid, pyramid_mako, Mako }:
 
 buildPythonPackage rec {
   pname = "pypugjs";
-  version = "5.9.7";
+  version = "5.9.8";
 
-  # PyPI source tarball is missing files
-  # https://github.com/kakulukia/pypugjs/issues/68
-  src = fetchFromGitHub {
-    owner = "kakulukia";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1wvl0n5c3xpani5yn1740f9yd72pjcqg7zy7sj4553m0mlwj9pvc";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1iy8k56rbslxcylhamdik2bd6gqqirrix55mrdn29zz9gl6vg1xi";
   };
 
   propagatedBuildInputs = [ six chardet ];
