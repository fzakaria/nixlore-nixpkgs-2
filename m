From: "Greg Roodt" <greg@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python: pip: 20.2.4 -> 20.3
Date: Tue, 01 Dec 2020 04:36:28 +0000
Message-ID: <105540.patch.525fba4019c9@nixpkgs.nixlore.dev>
In-Reply-To: <105540@nixpkgs.nixlore.dev>
References: <105540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105540/commits/525fba4019c947298d53883874cd1bb70882fc90
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bootstrapped-pip/default.nix        | 10 +++++++---
 pkgs/development/python-modules/pip/default.nix        |  5 -----
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index 5bfad7020a56..e70ca9310c39 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -1,8 +1,12 @@
-{ stdenv, python, fetchPypi, makeWrapper, unzip, makeSetupHook
+{ stdenv
+, python
+, makeWrapper
+, unzip
 , pipInstallHook
 , setuptoolsBuildHook
-, wheel, pip, setuptools
-, isPy27
+, wheel
+, pip
+, setuptools
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 2eb935cd9d9e..9b7c34fe81d9 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -1,5 +1,4 @@
 { lib
-, python
 , buildPythonPackage
 , bootstrapped-pip
 , fetchPypi
@@ -8,10 +7,6 @@
 , virtualenv
 , pretend
 , pytest
-, setuptools
-, wheel
-, isPy27
-, fetchpatch
 }:
 
 buildPythonPackage rec {
