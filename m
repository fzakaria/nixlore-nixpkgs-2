From: "Andrea Scarpino" <andrea@scarpino.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Run pytest
Date: Mon, 24 Jan 2022 21:36:40 +0000
Message-ID: <156612.patch.37b0af5e6ccb@nixpkgs.nixlore.dev>
In-Reply-To: <156612@nixpkgs.nixlore.dev>
References: <156612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156612/commits/37b0af5e6ccbb7ad6d07df6fb53a9836d9265a09
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/molecule/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index 1861a4e4e4c2..94eabd0954cc 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -11,6 +11,7 @@
 , cookiecutter
 , pluggy
 , pyyaml
+, pytestCheckHook
 , selinux-python
 , subprocess-tee
 }:
@@ -18,6 +19,7 @@
 buildPythonPackage rec {
   pname = "molecule";
   version = "3.5.2";
+  format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
@@ -48,6 +50,8 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  checkInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "molecule" ];
 
   meta = with lib; {
