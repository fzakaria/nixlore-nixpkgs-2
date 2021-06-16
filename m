From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.numpy: enable test on pypy
Date: Wed, 16 Jun 2021 11:22:33 +0000
Message-ID: <127071.patch.c4d866ad8793@nixpkgs.nixlore.dev>
In-Reply-To: <127071@nixpkgs.nixlore.dev>
References: <127071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127071/commits/c4d866ad8793ce68910f2f0da8e0eaf3b1f02ba4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug in question was closed in 2019 and I saw no issue building
pypyPackages.numpy.
---
 pkgs/development/python-modules/numpy/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index b73f7a0e9649..dbbd750acf5b 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -75,8 +75,6 @@ in buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
-  doCheck = !isPyPy; # numpy 1.16+ hits a bug in pypy's ctypes, using either numpy or pypy HEAD fixes this (https://github.com/numpy/numpy/issues/13807)
-
   checkInputs = [
     pytest
     hypothesis
