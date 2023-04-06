From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.dogtag-pki: use 'python-ldap', not an 'ldap' alias
Date: Thu, 06 Apr 2023 19:45:34 +0000
Message-ID: <225035.patch.562fc67aff9d@nixpkgs.nixlore.dev>
In-Reply-To: <225035@nixpkgs.nixlore.dev>
References: <225035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225035/commits/562fc67aff9d30376e6b37379204f8dddab108ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dogtag-pki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dogtag-pki/default.nix b/pkgs/development/python-modules/dogtag-pki/default.nix
index 4176e603aed1..db41cf80847b 100644
--- a/pkgs/development/python-modules/dogtag-pki/default.nix
+++ b/pkgs/development/python-modules/dogtag-pki/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchPypi, buildPythonPackage, cryptography,
-ldap, requests, six }:
+python-ldap, requests, six }:
 
 buildPythonPackage rec {
   pname = "dogtag-pki";
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     sha256 = "sha256-rQSnQPNYr5SyeNbKoFAbnGb2X/8utrfWLa8gu93hy2w=";
   };
 
-  buildInputs = [ cryptography ldap ];
+  buildInputs = [ cryptography python-ldap ];
   pythonImportsCheck = [ "pki" ];
   propagatedBuildInputs = [ requests six ];
 
