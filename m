From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.in-place: add setuptoos to nativeBuildInputs
Date: Sun, 31 Jul 2022 02:15:15 +0000
Message-ID: <184061.patch.5f4562e5d7c1@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061/commits/5f4562e5d7c190f95fad5b72b07f4895ecfd5bd1
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/in-place/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/in-place/default.nix b/pkgs/development/python-modules/in-place/default.nix
index 6490aea35983..7114fae94e98 100644
--- a/pkgs/development/python-modules/in-place/default.nix
+++ b/pkgs/development/python-modules/in-place/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , lib
 , pytestCheckHook
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -20,6 +21,10 @@ buildPythonPackage rec {
     substituteInPlace tox.ini --replace "--cov=in_place --no-cov-on-fail" ""
   '';
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   checkInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "in_place" ];
