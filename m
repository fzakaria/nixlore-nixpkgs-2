From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitime: disable on Python 3.11
Date: Sun, 12 Feb 2023 22:30:56 +0000
Message-ID: <216077.patch.63dafe797b24@nixpkgs.nixlore.dev>
In-Reply-To: <216077@nixpkgs.nixlore.dev>
References: <216077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216077/commits/63dafe797b2459fca196709cc6e6f04430da384f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing setuptoolsBuildPhase
nitime/_utils.c:196:12: fatal error: longintrepr.h: No such file or directory
  196 |   #include "longintrepr.h"
      |            ^~~~~~~~~~~~~~~
compilation terminated.
error: command '/nix/store/1y8i61anhs9hh1g5x3zw2fvdbivwixzg-gcc-wrapper-11.3.0/bin/gcc' failed with exit code 1
---
 pkgs/development/python-modules/nitime/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nitime/default.nix b/pkgs/development/python-modules/nitime/default.nix
index 183e2dfcfb77..3758b5ad1516 100644
--- a/pkgs/development/python-modules/nitime/default.nix
+++ b/pkgs/development/python-modules/nitime/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , isPy27
+, pythonAtLeast
 , pytestCheckHook
 , cython
 , numpy
@@ -14,7 +15,7 @@
 buildPythonPackage rec {
   pname = "nitime";
   version = "0.9";
-  disabled = isPy27;
+  disabled = isPy27 || pythonAtLeast "3.11";
 
   src = fetchPypi {
     inherit pname version;
