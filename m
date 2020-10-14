From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.titlecase: fix missing dependencies
Date: Wed, 14 Oct 2020 13:34:10 +0000
Message-ID: <100500.patch.c32feac8368e@nixpkgs.nixlore.dev>
In-Reply-To: <100500@nixpkgs.nixlore.dev>
References: <100500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100500/commits/c32feac8368e4650d9be6807c6b4589659b8d57d
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/titlecase/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/titlecase/default.nix b/pkgs/development/python-modules/titlecase/default.nix
index c1de2454e4b4..acc8b9c56705 100644
--- a/pkgs/development/python-modules/titlecase/default.nix
+++ b/pkgs/development/python-modules/titlecase/default.nix
@@ -1,4 +1,4 @@
-{buildPythonPackage, lib, nose, fetchPypi}:
+{ buildPythonPackage, lib, nose, fetchPypi, regex }:
 
 buildPythonPackage rec {
   pname = "titlecase";
@@ -9,6 +9,8 @@ buildPythonPackage rec {
     sha256 = "16e279edf085293bc9c44a68ce959c7d6cd5c653e6b5669a3a3640015cb63eb6";
   };
 
+  propagatedBuildInputs = [ regex ];
+
   checkInputs = [ nose ];
 
   meta = {
@@ -17,4 +19,3 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
   };
 }
-
