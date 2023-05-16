From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.patator: specify license
Date: Tue, 16 May 2023 07:31:17 +0000
Message-ID: <232170.patch.f83b7a87741e@nixpkgs.nixlore.dev>
In-Reply-To: <232170@nixpkgs.nixlore.dev>
References: <232170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232170/commits/f83b7a87741e1b384ac631597854774ef950d927
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- order inputs alphabetically
---
 .../python-modules/patator/default.nix        | 47 +++++++++++++------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/patator/default.nix b/pkgs/development/python-modules/patator/default.nix
index 2f0a9b9b62b7..95bbc785db92 100644
--- a/pkgs/development/python-modules/patator/default.nix
+++ b/pkgs/development/python-modules/patator/default.nix
@@ -1,16 +1,33 @@
-{ lib, buildPythonPackage, isPy27, fetchPypi
-, paramiko, pycurl, ajpy, impacket, pyopenssl, cx_oracle, mysqlclient
-, psycopg2, pycrypto, dnspython, ipy, pysnmp, pyasn1, pysqlcipher3 }:
-
+{ lib
+, ajpy
+, buildPythonPackage
+, cx_oracle
+, dnspython
+, fetchPypi
+, impacket
+, ipy
+, mysqlclient
+, paramiko
+, psycopg2
+, pyasn1
+, pycrypto
+, pycurl
+, pyopenssl
+, pysnmp
+, pysqlcipher3
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "patator";
   version = "0.9";
-  disabled = isPy27;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "68cb24bdc3042ee0d47a288b19a8b99a6c54bdbd4ddf0c5817d9b9ac0a0d8a15";
+    hash = "sha256-aMskvcMELuDUeiiLGai5mmxUvb1N3wxYF9m5rAoNihU=";
   };
 
   postPatch = ''
@@ -19,19 +36,19 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
-    paramiko
-    pycurl
     ajpy
-    impacket
-    pyopenssl
     cx_oracle
+    dnspython
+    impacket
+    ipy
     mysqlclient
+    paramiko
     psycopg2
+    pyasn1
     pycrypto
-    dnspython
-    ipy
+    pycurl
+    pyopenssl
     pysnmp
-    pyasn1
     pysqlcipher3
   ];
 
@@ -39,9 +56,9 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "multi-purpose brute-forcer";
+    description = "Multi-purpose brute-forcer";
     homepage = "https://github.com/lanjelot/patator";
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     maintainers = with maintainers; [ y0no SuperSandro2000 ];
   };
 }
