From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.deploykit: add pythonImportsCheck
Date: Tue, 13 Dec 2022 15:55:18 +0000
Message-ID: <205929.patch.ffd697364fdd@nixpkgs.nixlore.dev>
In-Reply-To: <205929@nixpkgs.nixlore.dev>
References: <205929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205929/commits/ffd697364fdd28e3bf02f396a2a84fcca413c699
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 pkgs/development/python-modules/deploykit/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/deploykit/default.nix b/pkgs/development/python-modules/deploykit/default.nix
index 671ac0213c51..87f734169ad1 100644
--- a/pkgs/development/python-modules/deploykit/default.nix
+++ b/pkgs/development/python-modules/deploykit/default.nix
@@ -5,12 +5,16 @@
 , bash
 , openssh
 , pytestCheckHook
+, pythonOlder
 , stdenv
 }:
 
 buildPythonPackage rec {
   pname = "deploykit";
   version = "1.0.2";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "numtide";
@@ -34,6 +38,10 @@ buildPythonPackage rec {
   # don't swallow stdout/stderr
   pytestFlagsArray = [ "-s" ];
 
+  pythonImportsCheck = [
+    "deploykit"
+  ];
+
   meta = with lib; {
     description = "Execute commands remote via ssh and locally in parallel with python";
     homepage = "https://github.com/numtide/deploykit";
