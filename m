From: "IvarWithoutBones" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyotp: disable on Python27
Date: Fri, 23 Oct 2020 02:31:41 +0000
Message-ID: <101439.patch.f041a6d0778e@nixpkgs.nixlore.dev>
In-Reply-To: <101439@nixpkgs.nixlore.dev>
References: <101439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101439/commits/f041a6d0778e5f424f4c637802abafcacf66f88a
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a348085020e35f7f8bbe7f7fad59081f2aad025)
---
 pkgs/development/python-modules/pyotp/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyotp/default.nix b/pkgs/development/python-modules/pyotp/default.nix
index 40efd6012910..310ad95808ac 100644
--- a/pkgs/development/python-modules/pyotp/default.nix
+++ b/pkgs/development/python-modules/pyotp/default.nix
@@ -1,17 +1,16 @@
-{ lib, buildPythonPackage, fetchPypi, isPy27, urllib3 }:
+{ lib, buildPythonPackage, fetchPypi, isPy27 }:
 
 buildPythonPackage rec {
   pname = "pyotp";
   version = "2.4.0";
+  disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "01eceab573181188fe038d001e42777884a7f5367203080ef5bda0e30fe82d28";
   };
 
-  doCheck = (!isPy27); # Tests import urllib3 in a way python27 does not support
-
-  checkInputs = [ urllib3 ];
+  pythonImportsCheck = [ "pyotp" ];
 
   meta = with lib; {
     description = "Python One Time Password Library";
