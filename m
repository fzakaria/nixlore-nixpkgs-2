From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.geoalchemy2: update pname
Date: Thu, 01 Sep 2022 01:35:13 +0000
Message-ID: <189208.patch.62f2cb4ecd4b@nixpkgs.nixlore.dev>
In-Reply-To: <189208@nixpkgs.nixlore.dev>
References: <189208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189208/commits/62f2cb4ecd4bd58bc424589db19298e289e70af9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on older Python releases
---
 .../python-modules/geoalchemy2/default.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/geoalchemy2/default.nix b/pkgs/development/python-modules/geoalchemy2/default.nix
index aff86128cfef..9eb4c8525a32 100644
--- a/pkgs/development/python-modules/geoalchemy2/default.nix
+++ b/pkgs/development/python-modules/geoalchemy2/default.nix
@@ -8,16 +8,20 @@
 , alembic
 , psycopg2
 , pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
-  pname = "GeoAlchemy2";
+  pname = "geoalchemy2";
   version = "0.12.4";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-PHs6bS/I6BpJYEPHgB9yuM35Ix33fN5n/KxqKuQzwEk=";
+    pname = "GeoAlchemy2";
+    inherit version;
+    hash = "sha256-PHs6bS/I6BpJYEPHgB9yuM35Ix33fN5n/KxqKuQzwEk=";
   };
 
   nativeBuildInputs = [
@@ -59,9 +63,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Toolkit for working with spatial databases";
-    homepage =  "http://geoalchemy.org/";
+    homepage =  "https://geoalchemy-2.readthedocs.io/";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
-
 }
