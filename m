From: "Josh Holland" <josh@inv.alid.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xarray: add setuptools to propagatedBuildInputs
Date: Thu, 09 Jul 2020 11:56:20 +0000
Message-ID: <92785.patch.c5d4f1a130fa@nixpkgs.nixlore.dev>
In-Reply-To: <92785@nixpkgs.nixlore.dev>
References: <92785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92785/commits/c5d4f1a130fa172a3195f13a5cba75837b5326d9
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has been required since 0.15.1.
---
 pkgs/development/python-modules/xarray/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index abce8ac12fe7..e04fa770e450 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -5,6 +5,7 @@
 , numpy
 , pandas
 , python
+, setuptools
 , isPy3k
 }:
 
@@ -18,7 +19,7 @@ buildPythonPackage rec {
   };
 
   checkInputs = [ pytest ];
-  propagatedBuildInputs = [numpy pandas];
+  propagatedBuildInputs = [ numpy pandas setuptools ];
 
   checkPhase = ''
     pytest $out/${python.sitePackages}
