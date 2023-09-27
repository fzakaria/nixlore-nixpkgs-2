From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.doc8: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:04:49 +0000
Message-ID: <257527.patch.f75aa192d17e@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/f75aa192d17e0858349a211cfe613e60bcafe85a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doc8/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/doc8/default.nix b/pkgs/development/python-modules/doc8/default.nix
index 8c687f583ad6..a42a3d441b15 100644
--- a/pkgs/development/python-modules/doc8/default.nix
+++ b/pkgs/development/python-modules/doc8/default.nix
@@ -12,6 +12,7 @@
 , setuptools-scm
 , stevedore
 , wheel
+, tomli
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,8 @@ buildPythonPackage rec {
     stevedore
     restructuredtext_lint
     pygments
+  ] ++ lib.optionals pythonOlder "3.11" [
+    tomli
   ];
 
   nativeCheckInputs = [
