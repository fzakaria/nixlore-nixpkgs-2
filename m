From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: use gcc9 for x86_32
Date: Mon, 04 Jan 2021 16:14:33 +0000
Message-ID: <108401.patch.bf3c1ed71e03@nixpkgs.nixlore.dev>
In-Reply-To: <108401@nixpkgs.nixlore.dev>
References: <108401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108401/commits/bf3c1ed71e034df26dcf7261b0736a9714d5c8fe
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsi686Linux.efivar is part of the nixos-unstable channel and currently
fails to build with gcc10.

Fixes https://github.com/NixOS/nixpkgs/issues/108375
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df1e8fdd0400..52e82edc1423 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9193,7 +9193,7 @@ in
     else ../development/compilers/gcc/10);
   gcc = if (with stdenv.targetPlatform; isVc4 || libc == "relibc")
     then gcc6 else
-      if stdenv.targetPlatform.isAarch64 then gcc9 else gcc10;
+      if stdenv.targetPlatform.isAarch64 || stdenv.targetPlatform.isx86_32 then gcc9 else gcc10;
   gcc-unwrapped = gcc.cc;
 
   gccStdenv = if stdenv.cc.isGNU then stdenv else stdenv.override {
