From: "Xinglu Chen" <public@yoctocell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b4: 0.6.2 -> 0.8.0
Date: Wed, 30 Mar 2022 14:10:36 +0000
Message-ID: <166423.patch.848cc20f3a38@nixpkgs.nixlore.dev>
In-Reply-To: <166423@nixpkgs.nixlore.dev>
References: <166423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166423/commits/848cc20f3a38aee64029df7afac0b0affaf9381d
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest release.
---
 pkgs/development/tools/b4/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/b4/default.nix b/pkgs/development/tools/b4/default.nix
index 30d38aac2ae0..ec5542e8f1a3 100644
--- a/pkgs/development/tools/b4/default.nix
+++ b/pkgs/development/tools/b4/default.nix
@@ -1,20 +1,14 @@
-{ lib, python3Packages }:
+{ lib, python3Packages, patatt }:
 
 python3Packages.buildPythonApplication rec {
   pname = "b4";
-  version = "0.6.2";
+  version = "0.8.0";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1j904dy9cwxl85k2ngc498q5cdnqwsmw3jibjr1m55w8aqdck68z";
+    sha256 = "sha256-fVHW27KIBT/GQ7hOx67qpVlOHLjHwdQcYl2XgCPTvoQ=";
   };
 
-  preConfigure = ''
-    substituteInPlace setup.py \
-      --replace 'requests~=2.24.0' 'requests~=2.25' \
-      --replace 'dnspython~=2.0.0' 'dnspython~=2.1'
-  '';
-
   # tests make dns requests and fails
   doCheck = false;
 
@@ -22,10 +16,7 @@ python3Packages.buildPythonApplication rec {
     requests
     dnspython
     dkimpy
-
-    # These may be required in the future for other patch attestation features
-    #pycryptodomex~=3.9.9
-    #PyNaCl
+    patatt
   ];
 
   meta = with lib; {
