From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.shiboken6: fix build with clang-based stdenvs
Date: Tue, 05 Sep 2023 22:17:28 +0000
Message-ID: <253534.patch.38d217483363@nixpkgs.nixlore.dev>
In-Reply-To: <253534@nixpkgs.nixlore.dev>
References: <253534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253534/commits/38d217483363bae4a62727c0395fd2e075199d13
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `llvmPackages.stdenv` results in linking against a different
libc++ than the one linked by Qt, which causes it to crash.
---
 pkgs/development/python-modules/shiboken6/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index 9bf4f0d6482e0..bbbe7c9986244 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -9,7 +9,10 @@
 , libxcrypt
 }:
 
-llvmPackages.stdenv.mkDerivation rec {
+let
+  stdenv' = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
+in
+stdenv'.mkDerivation rec {
   pname = "shiboken6";
   version = "6.5.0";
 
