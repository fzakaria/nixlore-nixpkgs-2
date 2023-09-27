From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.boschshcpy: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:22 +0000
Message-ID: <257527.patch.99e07394d962@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/99e07394d96221be39c2598b89960ae376c3c176
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boschshcpy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/boschshcpy/default.nix b/pkgs/development/python-modules/boschshcpy/default.nix
index b8aeb5c15762..0754e22bcd49 100644
--- a/pkgs/development/python-modules/boschshcpy/default.nix
+++ b/pkgs/development/python-modules/boschshcpy/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, setuptools
 , cryptography
 , fetchFromGitHub
 , getmac
@@ -23,6 +24,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
     cryptography
     getmac
     requests
