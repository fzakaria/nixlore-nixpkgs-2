From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cppy: enable tests, add pythonImportsCheck
Date: Wed, 16 Mar 2022 18:22:09 +0000
Message-ID: <164469.patch.698af35a8ec2@nixpkgs.nixlore.dev>
In-Reply-To: <164469@nixpkgs.nixlore.dev>
References: <164469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164469/commits/698af35a8ec2e6ba89d2e0398e6a8524a1e2954e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not much, but it's something, at least.
---
 pkgs/development/python-modules/cppy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cppy/default.nix b/pkgs/development/python-modules/cppy/default.nix
index 4d5465d98a97..9c41a16abfbe 100644
--- a/pkgs/development/python-modules/cppy/default.nix
+++ b/pkgs/development/python-modules/cppy/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , isPy3k
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -13,12 +14,12 @@ buildPythonPackage rec {
     sha256 = "sha256-leiGLk+CbD8qa3tlgzOxYvgMvp+UOqDQp6ay74UK7/w=";
   };
 
-  # Headers-only library, no tests
-  doCheck = false;
-
   # Not supported
   disabled = !isPy3k;
 
+  checkInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "cppy" ];
+
   meta = {
     description = "C++ headers for C extension development";
     homepage = "https://github.com/nucleic/cppy";
