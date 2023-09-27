From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.aiosql: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:12 +0000
Message-ID: <257527.patch.1833573c8ad8@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/1833573c8ad8aea44ab2853f37c476cd6d62be65
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosql/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index 88a1c7aa37ca..622297d89637 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -4,6 +4,7 @@
 , poetry-core
 , pytestCheckHook
 , sphinxHook
+, setuptools
 , sphinx-rtd-theme
 }:
 
@@ -29,6 +30,10 @@ buildPythonPackage rec {
     sphinx-rtd-theme
   ];
 
+  propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
+  ];
+
   pythonImportsCheck = [ "aiosql" ];
 
   meta = with lib; {
