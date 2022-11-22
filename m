From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dar: use llvmPackages_12 rather than gcc on Darwin
Date: Tue, 22 Nov 2022 06:12:56 +0000
Message-ID: <202310.patch.d19012b4b9b4@nixpkgs.nixlore.dev>
In-Reply-To: <202310@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310/commits/d19012b4b9b4f8b5e3ef6b870804fd2a58506357
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out by @wegank in
https://github.com/NixOS/nixpkgs/pull/202218#issuecomment-1322708760, a newer
clang also works.
---
 pkgs/tools/backup/dar/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
index 3652529805c6..2ee7331a7338 100644
--- a/pkgs/tools/backup/dar/default.nix
+++ b/pkgs/tools/backup/dar/default.nix
@@ -1,4 +1,4 @@
-{ lib, gccStdenv, fetchurl
+args @ { lib, stdenv, llvmPackages_12, fetchurl
 , which
 , attr, e2fsprogs
 , curl, libargon2, librsync, libthreadar
@@ -10,9 +10,9 @@
 with lib;
 
 let
-  # Fails to build with clang on Darwin:
+  # Fails to build with clang-11 on Darwin:
   # error: exception specification of overriding function is more lax than base version
-  stdenv = gccStdenv;
+  stdenv = if args.stdenv.isDarwin then llvmPackages_12.stdenv else args.stdenv;
 in
 
 stdenv.mkDerivation rec {
