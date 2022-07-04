From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.google-auth: remove pyopenssl
Date: Mon, 04 Jul 2022 14:46:16 +0000
Message-ID: <180124.patch.669577c0bb22@nixpkgs.nixlore.dev>
In-Reply-To: <180124@nixpkgs.nixlore.dev>
References: <180124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180124/commits/669577c0bb222d3b850b8444e9713f61d277ee21
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pyopenssl is in `extras_require` (optional), and only needed if mTLS feature is
enabled (disabled by default) https://github.com/googleapis/google-auth-library-python/pull/697

This will also make google-auth available on aarch64-darwin since
pyopenssl is broken https://github.com/NixOS/nixpkgs/pull/172397
---
 pkgs/development/python-modules/google-auth/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index 36ed89118994..3882f3571e4d 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -13,7 +13,6 @@
 , pytest-localserver
 , responses
 , rsa
-, pyopenssl
 }:
 
 buildPythonPackage rec {
@@ -29,7 +28,6 @@ buildPythonPackage rec {
     cachetools
     pyasn1-modules
     rsa
-    pyopenssl
     pyu2f
   ];
 
