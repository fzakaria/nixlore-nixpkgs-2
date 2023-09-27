From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.diofant: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:40 +0000
Message-ID: <257527.patch.13d801fcdd01@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/13d801fcdd01635bf2d306244750d0af7ef6b8de
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diofant/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
index 303d00bbff29..873dbe9b7363 100644
--- a/pkgs/development/python-modules/diofant/default.nix
+++ b/pkgs/development/python-modules/diofant/default.nix
@@ -8,6 +8,7 @@
 , numpy
 , pythonOlder
 , scipy
+, setuptools
 , setuptools-scm
 , wheel
 }:
@@ -39,6 +40,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     mpmath
+    numpy
+    scipy
+    setuptools # needed for 'pkg_resources'
   ];
 
   passthru.optional-dependencies = {
