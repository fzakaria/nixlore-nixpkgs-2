From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyext: fix build for python 3.11
Date: Sun, 13 Nov 2022 12:09:18 +0000
Message-ID: <201012.patch.a665912cc73d@nixpkgs.nixlore.dev>
In-Reply-To: <201012@nixpkgs.nixlore.dev>
References: <201012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201012/commits/a665912cc73df3e9d6685777fe40e9a5e9f1c9ad
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyext/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyext/default.nix b/pkgs/development/python-modules/pyext/default.nix
index eb88bf785860..fa2a29d50b7b 100644
--- a/pkgs/development/python-modules/pyext/default.nix
+++ b/pkgs/development/python-modules/pyext/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchFromGitHub }:
+{ lib, buildPythonPackage, fetchFromGitHub, fetchpatch }:
 
 buildPythonPackage {
     pname = "pyext";
@@ -6,12 +6,20 @@ buildPythonPackage {
 
     # Latest release not on Pypi or tagged since 2015
     src = fetchFromGitHub {
-      owner = "kirbyfan64";
+      owner = "refi64";
       repo = "PyExt";
       rev = "1e018b12752ceb279f11aee123ed773d63dcec7e";
       sha256 = "16km897ng6lgjs39hv83xragdxh0mhyw6ds0qkm21cyci1k5m1vm";
     };
 
+    patches = [
+      (fetchpatch {
+        name = "fix-for-python-3.11.patch";
+        url = "https://github.com/refi64/PyExt/commit/01dd1c68ec3a44379179b602633a0aecb52c5633.patch";
+        hash = "sha256-kaqWYOR/Ool9Htjr3n4mHq5fxICkXXFGa2tBa33OfIk=";
+      })
+    ];
+
     # Has no test suite
     doCheck = false;
 
