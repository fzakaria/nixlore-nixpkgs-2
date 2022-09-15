From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mypy: add setuptools as native build input
Date: Thu, 15 Sep 2022 12:22:22 +0000
Message-ID: <191327.patch.4f2a912f469e@nixpkgs.nixlore.dev>
In-Reply-To: <191327@nixpkgs.nixlore.dev>
References: <191327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191327/commits/4f2a912f469e68d7511b5efbc0eb8633356948da
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because it is the build system used by mypy. In the past, the dependency
was implictly fulfilled because setuptools was added by
buildPythonPackage.
---
 pkgs/development/python-modules/mypy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index a517427d8033..e62a84ae91dd 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -13,6 +13,7 @@
 , pytestCheckHook
 , python
 , pythonOlder
+, setuptools
 , six
 , typed-ast
 , typing-extensions
@@ -35,6 +36,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    setuptools
     types-typed-ast
   ];
 
