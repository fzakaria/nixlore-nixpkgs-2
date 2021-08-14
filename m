From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tzlocal: 2.1 -> 3.0
Date: Sat, 14 Aug 2021 16:25:25 +0000
Message-ID: <134052.patch.222fd09e38b8@nixpkgs.nixlore.dev>
In-Reply-To: <134052@nixpkgs.nixlore.dev>
References: <134052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134052/commits/222fd09e38b8530bc3f3e97844af576b73da3016
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tzlocal/default.nix        | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tzlocal/default.nix b/pkgs/development/python-modules/tzlocal/default.nix
index c5514cfa53a4..56f05779ae8f 100644
--- a/pkgs/development/python-modules/tzlocal/default.nix
+++ b/pkgs/development/python-modules/tzlocal/default.nix
@@ -1,17 +1,27 @@
-{ lib, buildPythonPackage, fetchPypi
-, pytz }:
+{ lib
+, backports-zoneinfo
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, pytz
+}:
 
 buildPythonPackage rec {
   pname = "tzlocal";
-  version = "2.1";
-
-  propagatedBuildInputs = [ pytz ];
+  version = "3.0";
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "643c97c5294aedc737780a49d9df30889321cbe1204eac2c2ec6134035a92e44";
+    sha256 = "sha256-9ObjbbUEmeDZL3m2c2EEHwSOJgnRZuk0VrUHRtxK7xI=";
   };
 
+  propagatedBuildInputs = [
+    pytz
+  ]  ++ lib.optionals (pythonOlder "3.9") [
+    backports-zoneinfo
+  ];
+
   # test fail (timezone test fail)
   doCheck = false;
 
