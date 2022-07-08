From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.h5netcdf: add pythonImportsCheck
Date: Fri, 08 Jul 2022 09:05:32 +0000
Message-ID: <180671.patch.d56221e143ab@nixpkgs.nixlore.dev>
In-Reply-To: <180671@nixpkgs.nixlore.dev>
References: <180671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180671/commits/d56221e143ab92187738ffa613d4a0b65d9db7b2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/h5netcdf/default.nix         | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
index 26902e09aaca..7afa664c1a85 100644
--- a/pkgs/development/python-modules/h5netcdf/default.nix
+++ b/pkgs/development/python-modules/h5netcdf/default.nix
@@ -12,10 +12,13 @@
 buildPythonPackage rec {
   pname = "h5netcdf";
   version = "1.0.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-d2cE+s2LgiRtbUBoxQXDibO3C5v5kgzPusfzXNxjTaw=";
+    hash = "sha256-d2cE+s2LgiRtbUBoxQXDibO3C5v5kgzPusfzXNxjTaw=";
   };
 
  nativeBuildInputs = [
@@ -31,14 +34,16 @@ buildPythonPackage rec {
     netcdf4
   ];
 
-  disabled = pythonOlder "3.6";
-
   dontUseSetuptoolsCheck = true;
 
-  meta = {
+  pythonImportsCheck = [
+    "h5netcdf"
+  ];
+
+  meta = with lib; {
     description = "netCDF4 via h5py";
     homepage = "https://github.com/shoyer/h5netcdf";
-    license = lib.licenses.bsd3;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
-
 }
