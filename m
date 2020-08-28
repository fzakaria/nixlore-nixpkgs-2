From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] oh-my-zsh: apply patch to remove usages of perl
Date: Fri, 28 Aug 2020 10:34:26 +0000
Message-ID: <96532.patch.b07a1dc74383@nixpkgs.nixlore.dev>
In-Reply-To: <96532@nixpkgs.nixlore.dev>
References: <96532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96532/commits/b07a1dc743837562087406e6d62aa011deb88f06
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/91213 removed `perl` from $PATH.

This adds a patch to oh-my-zsh, using `sed` instead of `perl` to do the
regexp substitution.
---
 pkgs/shells/zsh/oh-my-zsh/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/zsh/oh-my-zsh/default.nix b/pkgs/shells/zsh/oh-my-zsh/default.nix
index ddc0ae1a2adb..b70d62ffb101 100644
--- a/pkgs/shells/zsh/oh-my-zsh/default.nix
+++ b/pkgs/shells/zsh/oh-my-zsh/default.nix
@@ -1,7 +1,7 @@
 # This script was inspired by the ArchLinux User Repository package:
 #
 #   https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=oh-my-zsh-git
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, fetchpatch }:
 
 stdenv.mkDerivation rec {
   version = "2020-08-24";
@@ -14,6 +14,12 @@ stdenv.mkDerivation rec {
     sha256 = "0af37smv0bqw37bng2halzgszf8y3m2sxahdff54m16asm0py2cr";
   };
 
+  patches = [(fetchpatch {
+    # TODO: remove once https://github.com/ohmyzsh/ohmyzsh/pull/9210 is merged
+    name = "0001-pygmalion-use-pure-zsh-instead-of-perl.patch";
+    url = "https://github.com/flokli/ohmyzsh/commit/299b48ce422957c0f5ca06cd5ccade55e0a08d87.patch";
+    sha256 = "1cxj3c9bbcqd8zj9fccn117n2rzhx6krzbl4db059g2vsycadwmi";
+  })];
 
   installPhase = ''
     outdir=$out/share/oh-my-zsh
