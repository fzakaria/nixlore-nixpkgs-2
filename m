From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3.pkgs.curio: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:09 +0000
Message-ID: <150251.patch.8ba79ea2795f@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/8ba79ea2795fd7cb309cbd7f57bee9cb5b3fa63d
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/curio/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/curio/default.nix b/pkgs/development/python-modules/curio/default.nix
index 1a0f4e2d9fe7..34c361f5d189 100644
--- a/pkgs/development/python-modules/curio/default.nix
+++ b/pkgs/development/python-modules/curio/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , isPy3k
 , pytestCheckHook
 , sphinx
@@ -12,9 +12,11 @@ buildPythonPackage rec {
   version = "1.5";
   disabled = !isPy3k;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-rwghLlkLt9qOTMOcQgEnEUlNwg1iLxYhVbopbMLjvBA=";
+  src = fetchFromGitHub {
+     owner = "dabeaz";
+     repo = "curio";
+     rev = "1.5";
+     sha256 = "06rvcqs8qysdl7sn1h5w53s0xfgmrqvmdxp9ycbfh0y8ff1c582w";
   };
 
   checkInputs = [
