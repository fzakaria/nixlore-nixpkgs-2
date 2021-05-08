From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mwoauth: remve restriction PyJWT < 2.0.0
Date: Sat, 08 May 2021 09:51:38 +0000
Message-ID: <122173.patch.62da9897f891@nixpkgs.nixlore.dev>
In-Reply-To: <122173@nixpkgs.nixlore.dev>
References: <122173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122173/commits/62da9897f8917e9af9dbf5eae81459d2523ffc78
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mwoauth/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/mwoauth/default.nix b/pkgs/development/python-modules/mwoauth/default.nix
index 0a73e99391e2..64c35f8ba59e 100644
--- a/pkgs/development/python-modules/mwoauth/default.nix
+++ b/pkgs/development/python-modules/mwoauth/default.nix
@@ -1,11 +1,13 @@
-{ lib
-, buildPythonPackage
-, six
+{ buildPythonPackage
+, fetchPypi
+, flask
+, lib
+, oauthlib
 , pyjwt
+, pytest
 , requests
-, oauthlib
 , requests_oauthlib
-, fetchPypi
+, six
 }:
 
 buildPythonPackage rec {
@@ -17,8 +19,11 @@ buildPythonPackage rec {
     sha256 = "9e0d70a1fa6f452584de1cb853ae6c11f41233549f7839cfb879f99410f6ad46";
   };
 
-  # package has no tests
-  doCheck = false;
+  checkInputs = [ flask pytest ];
+
+  patchPhase = ''
+    sed -i 's/PyJWT>=1.0.1,<2.0.0/PyJWT>=1.0.1,<3.0.0/g' setup.py
+  '';
 
   propagatedBuildInputs = [ six pyjwt requests oauthlib requests_oauthlib ];
 
