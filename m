From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3.pkgs.ci-info: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:35 +0000
Message-ID: <150251.patch.d5f066c36daa@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/d5f066c36daa2f68ec04840539bcdbeb88ec99d0
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/ci-info/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ci-info/default.nix b/pkgs/development/python-modules/ci-info/default.nix
index d27f7cf0a82a..e1ce4e4c91ec 100644
--- a/pkgs/development/python-modules/ci-info/default.nix
+++ b/pkgs/development/python-modules/ci-info/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, isPy27, fetchPypi, pytest, pytestCheckHook }:
+{ lib, buildPythonPackage, isPy27, fetchFromGitHub, pytest, pytestCheckHook }:
 
 buildPythonPackage rec {
   version = "0.2.0";
@@ -6,9 +6,11 @@ buildPythonPackage rec {
 
   disabled = isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "05j6pamk8sd51qmvpkl3f7sxajmncrqm0cz6n6bqgsvzjwn66w6x";
+  src = fetchFromGitHub {
+     owner = "mgxd";
+     repo = "ci-info";
+     rev = "0.2.0";
+     sha256 = "1z40pbpbcsqbxnldgggpi94c5gp9azf3b2c68nfjww13m1qizsdm";
   };
 
   checkInputs = [ pytest pytestCheckHook ];
