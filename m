From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.h5netcdf: 0.8.1 -> 1.0.1
Date: Fri, 08 Jul 2022 09:05:31 +0000
Message-ID: <180671.patch.ab77b42008c3@nixpkgs.nixlore.dev>
In-Reply-To: <180671@nixpkgs.nixlore.dev>
References: <180671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180671/commits/ab77b42008c31c21eec66b7d6ff079a1ed7d12d4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/h5netcdf/default.nix            | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
index 23a8c4ddcb26..26902e09aaca 100644
--- a/pkgs/development/python-modules/h5netcdf/default.nix
+++ b/pkgs/development/python-modules/h5netcdf/default.nix
@@ -6,23 +6,21 @@
 , pytestCheckHook
 , netcdf4
 , pythonOlder
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "h5netcdf";
-  version = "0.8.1";
+  version = "1.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "09bbnpsvwksb07wijn7flyyza56h5b2g2cw0hb3slmwxz6cgcjmr";
+    sha256 = "sha256-d2cE+s2LgiRtbUBoxQXDibO3C5v5kgzPusfzXNxjTaw=";
   };
 
-  patches = [
-    (fetchpatch{
-      url = "https://patch-diff.githubusercontent.com/raw/h5netcdf/h5netcdf/pull/82.patch";
-    sha256 = "0x9bq9jl4kvw152adkpcyqslhpi7miv80hrnpl2w2y798mmbs0s4";
-    })
-  ];
+ nativeBuildInputs = [
+   setuptools-scm
+ ];
 
   propagatedBuildInputs = [
     h5py
