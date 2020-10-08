From: "IvarWithoutBones" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyotp: fix tests
Date: Thu, 08 Oct 2020 10:25:41 +0000
Message-ID: <100025.patch.b7a20d095b19@nixpkgs.nixlore.dev>
In-Reply-To: <100025@nixpkgs.nixlore.dev>
References: <100025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100025/commits/b7a20d095b19bd9fb04ee23fd5f9f16796544457
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae23d0bf634d460be9e75702f369a08c1c2e64ba)
---
 pkgs/development/python-modules/pyotp/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyotp/default.nix b/pkgs/development/python-modules/pyotp/default.nix
index 1a3d674779be..40efd6012910 100644
--- a/pkgs/development/python-modules/pyotp/default.nix
+++ b/pkgs/development/python-modules/pyotp/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, fetchPypi, isPy27, urllib3 }:
 
 buildPythonPackage rec {
   pname = "pyotp";
@@ -9,6 +9,10 @@ buildPythonPackage rec {
     sha256 = "01eceab573181188fe038d001e42777884a7f5367203080ef5bda0e30fe82d28";
   };
 
+  doCheck = (!isPy27); # Tests import urllib3 in a way python27 does not support
+
+  checkInputs = [ urllib3 ];
+
   meta = with lib; {
     description = "Python One Time Password Library";
     homepage = "https://github.com/pyotp/pyotp";
