From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] python3Packages.tensorflow: use the correct gast version
Date: Wed, 08 Sep 2021 05:35:14 +0000
Message-ID: <137069.patch.364bc2bf303d@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/364bc2bf303debaee17d738406cb771a8bc60fa7
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 1654dd4b60f9..594b4f9c632f 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -27,7 +27,7 @@
 # Common deps
 , git, pybind11, which, binutils, glibcLocales, cython, perl
 # Common libraries
-, jemalloc, mpi, gast, grpc, sqlite, boringssl, jsoncpp
+, jemalloc, mpi, gast_0_4, grpc, sqlite, boringssl, jsoncpp
 , curl, snappy, flatbuffers-core, lmdb-core, icu, double-conversion, libpng, libjpeg_turbo, giflib
 # Upsteam by default includes cuda support since tensorflow 1.15. We could do
 # that in nix as well. It would make some things easier and less confusing, but
@@ -99,7 +99,7 @@ let
       astunparse
       dill
       flatbuffers-python
-      gast
+      gast_0_4
       google-pasta
       grpcio
       h5py
@@ -136,7 +136,6 @@ let
       sed -i 's/h5py ~= 3.1.0/h5py >= 3.1.0/' tensorflow/tools/pip_package/setup.py
       sed -i 's/six ~= 1.15.0/six >= 1.15.0/' tensorflow/tools/pip_package/setup.py
       sed -i 's/wheel ~= 0.35/wheel >= 0.35/' tensorflow/tools/pip_package/setup.py
-      sed -i 's/gast == 0.4.0/gast >= 0.4.0/' tensorflow/tools/pip_package/setup.py
     '';
 
     # On update, it can be useful to steal the changes from gentoo
@@ -381,7 +380,7 @@ in buildPythonPackage {
     astunparse
     dill
     flatbuffers-python
-    gast
+    gast_0_4
     google-pasta
     grpcio
     h5py
