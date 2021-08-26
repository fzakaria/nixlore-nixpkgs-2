From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python39Packages.aioprocessing: simplify disabled, add import check
Date: Thu, 26 Aug 2021 22:33:27 +0000
Message-ID: <135837.patch.03eec0aef355@nixpkgs.nixlore.dev>
In-Reply-To: <135837@nixpkgs.nixlore.dev>
References: <135837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135837/commits/03eec0aef355e7c66492bb4039cf6de6832143b4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioprocessing/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioprocessing/default.nix b/pkgs/development/python-modules/aioprocessing/default.nix
index 04963f1d09b1..50e4140c183e 100644
--- a/pkgs/development/python-modules/aioprocessing/default.nix
+++ b/pkgs/development/python-modules/aioprocessing/default.nix
@@ -1,13 +1,13 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pythonAtLeast
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "aioprocessing";
   version = "1.1.0";
-  disabled = !(pythonAtLeast "3.4");
+  disabled = pythonOlder "3.4";
 
   src = fetchPypi {
     inherit pname version;
@@ -17,6 +17,8 @@ buildPythonPackage rec {
   # Tests aren't included in pypi package
   doCheck = false;
 
+  pythonImportsCheck = [ "aioprocessing" ];
+
   meta = {
     description = "A library that integrates the multiprocessing module with asyncio";
     homepage = "https://github.com/dano/aioprocessing";
