From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.faust-cchardet: Fake cchardet dist-info
Date: Tue, 07 Mar 2023 21:18:28 +0000
Message-ID: <220052.patch.2d5301979dc8@nixpkgs.nixlore.dev>
In-Reply-To: <220052@nixpkgs.nixlore.dev>
References: <220052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220052/commits/2d5301979dc8b0f797c47f515ec2fe03e1d220e5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow using faust-cchardet as a drop-in replacement, when cchardet
is pinned. Fixes e.g. appdaemon.
---
 pkgs/development/python-modules/faust-cchardet/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/faust-cchardet/default.nix b/pkgs/development/python-modules/faust-cchardet/default.nix
index ca2cdc02162e..ad979dbaf6ab 100644
--- a/pkgs/development/python-modules/faust-cchardet/default.nix
+++ b/pkgs/development/python-modules/faust-cchardet/default.nix
@@ -7,6 +7,7 @@
 , setuptools
 , wheel
 , pytestCheckHook
+, python
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,12 @@ buildPythonPackage rec {
     wheel
   ];
 
+  postFixup = ''
+    # fake cchardet distinfo, so packages that depend on cchardet
+    # accept it as a drop-in replacement
+    ln -s $out/${python.sitePackages}/{faust_,}cchardet-${version}.dist-info
+  '';
+
   pythonImportsCheck = [
     "cchardet"
   ];
