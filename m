From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3.pkgs.h5py: add build dependencies and fix constraints
Date: Tue, 01 Aug 2023 09:34:03 +0000
Message-ID: <246529.patch.ed56f4da8ffa@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/ed56f4da8ffa2d4a39bbb35ab775c7e0714d7954
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 4d611cbaf2ab..3075c059ef29 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , pythonOlder
 , setuptools
+, wheel
 , numpy
 , hdf5
 , cython
@@ -32,6 +33,9 @@ in buildPythonPackage rec {
 
   # avoid strict pinning of numpy
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'oldest-supported-numpy' 'numpy'
+
     substituteInPlace setup.py \
       --replace "numpy ==" "numpy >=" \
       --replace "mpi4py ==" "mpi4py >="
@@ -52,6 +56,7 @@ in buildPythonPackage rec {
     cython
     pkgconfig
     setuptools
+    wheel
   ];
 
   buildInputs = [ hdf5 ]
