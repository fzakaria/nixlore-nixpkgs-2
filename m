From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyradios: Fix package
Date: Thu, 28 Apr 2022 13:19:11 +0000
Message-ID: <170774.patch.e5e550d9f0ff@nixpkgs.nixlore.dev>
In-Reply-To: <170774@nixpkgs.nixlore.dev>
References: <170774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170774/commits/e5e550d9f0ffd2ee801fb04236ba8e514977c834
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs setuptools at runtime. Probably a regression of
c838a3ac1e407d6890920f68ec9584abff5d566e.
---
 pkgs/development/python-modules/pyradios/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyradios/default.nix b/pkgs/development/python-modules/pyradios/default.nix
index 06d5f9724833..da140669e8d2 100644
--- a/pkgs/development/python-modules/pyradios/default.nix
+++ b/pkgs/development/python-modules/pyradios/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , appdirs
 , requests
+, setuptools
 , pythonOlder
 }:
 
@@ -21,6 +22,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     appdirs
     requests
+    setuptools
   ];
 
   # Tests and pythonImportsCheck require network access
