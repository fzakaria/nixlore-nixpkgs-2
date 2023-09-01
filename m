From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.pyinstrument: add format
Date: Fri, 01 Sep 2023 10:53:45 +0000
Message-ID: <252751.patch.024b3b075bcd@nixpkgs.nixlore.dev>
In-Reply-To: <252751@nixpkgs.nixlore.dev>
References: <252751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252751/commits/024b3b075bcd88271474a0de5ff6f6b0e945b3d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinstrument/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pyinstrument/default.nix b/pkgs/development/python-modules/pyinstrument/default.nix
index ed83f9e138e46..4cc60efbc6378 100644
--- a/pkgs/development/python-modules/pyinstrument/default.nix
+++ b/pkgs/development/python-modules/pyinstrument/default.nix
@@ -3,11 +3,14 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
+, setuptools
+, wheel
 }:
 
 buildPythonPackage rec {
   pname = "pyinstrument";
   version = "4.5.2";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -18,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-VL/JzgMxn5zABfmol+5oofR1RjyxTdzvUi6JnwsSFao=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
   # Module import recursion
   doCheck = false;
 
