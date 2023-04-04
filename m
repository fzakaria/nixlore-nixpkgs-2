From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.distlib: remove unnecessary and unreproducible exe's
Date: Tue, 04 Apr 2023 15:33:04 +0000
Message-ID: <224670.patch.68ee8c7d3930@nixpkgs.nixlore.dev>
In-Reply-To: <224670@nixpkgs.nixlore.dev>
References: <224670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224670/commits/68ee8c7d393071f42efdc8c6d10ea2bfd600ffe2
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dates are embedded

arch does the same thing

https://github.com/archlinux/svntogit-community/blob/4858f1493d6eaf5357df10a768d41adc116991b7/trunk/PKGBUILD#L22
---
 pkgs/development/python-modules/distlib/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/distlib/default.nix b/pkgs/development/python-modules/distlib/default.nix
index ae14cc008c8d..f9668720653b 100644
--- a/pkgs/development/python-modules/distlib/default.nix
+++ b/pkgs/development/python-modules/distlib/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , setuptools
@@ -18,6 +19,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  postFixup = lib.optionalString (!stdenv.targetPlatform.isWindows) ''
+    find $out -name '*.exe' -delete
+  '';
+
   pythonImportsCheck = [
     "distlib"
     "distlib.database"
@@ -39,4 +44,3 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ lnl7 ];
   };
 }
-
