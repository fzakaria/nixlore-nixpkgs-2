From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.betterproto: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:21 +0000
Message-ID: <257527.patch.09dfaad6f524@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/09dfaad6f5247e4e7dad04311130785c1974c33e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/betterproto/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
index 6de1933fca8d..3873010245ea 100644
--- a/pkgs/development/python-modules/betterproto/default.nix
+++ b/pkgs/development/python-modules/betterproto/default.nix
@@ -3,6 +3,7 @@
 , lib
 , pythonOlder
 , poetry-core
+, setuptools
 , grpclib
 , python-dateutil
 , black
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
     grpclib
     python-dateutil
   ];
