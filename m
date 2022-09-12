From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbfd: add CC_FOR_BUILD into depends
Date: Mon, 12 Sep 2022 08:44:13 +0000
Message-ID: <190897.patch.58c0decef2cf@nixpkgs.nixlore.dev>
In-Reply-To: <190897@nixpkgs.nixlore.dev>
References: <190897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190897/commits/58c0decef2cfd4c8040fa8ec2559d27fffbb9b7b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change cross-compiling libbfd fails as:

      GEN      doc/bfdver.texi
      CCLD     doc/chew.stamp
    ...-bash-5.1-p16/bin/bash: line 1: gcc: command not found

Tested on `pkgsCross.riscv64.libbfd`.
---
 pkgs/development/tools/misc/binutils/libbfd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/binutils/libbfd.nix b/pkgs/development/tools/misc/binutils/libbfd.nix
index ff5e2f1a1815..16737a7b5ee8 100644
--- a/pkgs/development/tools/misc/binutils/libbfd.nix
+++ b/pkgs/development/tools/misc/binutils/libbfd.nix
@@ -1,4 +1,5 @@
 { lib, stdenv
+, buildPackages
 , gnu-config, autoreconfHook, bison, binutils-unwrapped, texinfo
 , libiberty, libintl, zlib
 }:
@@ -29,6 +30,7 @@ stdenv.mkDerivation {
   strictDeps = true;
   nativeBuildInputs = [ autoreconfHook bison texinfo ];
   buildInputs = [ libiberty zlib ] ++ lib.optionals stdenv.isDarwin [ libintl ];
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   configurePlatforms = [ "build" "host" ];
   configureFlags = [
