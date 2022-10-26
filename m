From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.boto: fix compatibility with Python 3.10
Date: Wed, 26 Oct 2022 20:19:20 +0000
Message-ID: <197967.patch.c53b4eb9a00a@nixpkgs.nixlore.dev>
In-Reply-To: <197967@nixpkgs.nixlore.dev>
References: <197967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197967/commits/c53b4eb9a00a06ee3e607629bb01ef83eb6663c3
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/boto/default.nix b/pkgs/development/python-modules/boto/default.nix
index 586f023f8009..3dbe709cb796 100644
--- a/pkgs/development/python-modules/boto/default.nix
+++ b/pkgs/development/python-modules/boto/default.nix
@@ -12,7 +12,6 @@
 buildPythonPackage rec {
   pname = "boto";
   version = "2.49.0";
-  disabled = pythonAtLeast "3.10"; # cannot import name 'Mapping' from 'collections'
 
   src = fetchPypi {
     inherit pname version;
@@ -25,6 +24,11 @@ buildPythonPackage rec {
     ./bug-953970_python3.8-compat.patch
   ];
 
+  postPatch = ''
+    substituteInPlace boto/dynamodb/types.py --replace 'from collections import Mapping' 'from collections.abc import Mapping'
+    substituteInPlace boto/mws/connection.py --replace 'import collections' 'import collections.abc as collections'
+  '';
+
   checkPhase = ''
     ${python.interpreter} tests/test.py default
   '';
