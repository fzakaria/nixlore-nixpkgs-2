From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "rustc: build with jemalloc"
Date: Wed, 21 Sep 2022 23:26:46 +0000
Message-ID: <192328.patch.4b10bb993992@nixpkgs.nixlore.dev>
In-Reply-To: <192328@nixpkgs.nixlore.dev>
References: <192328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192328/commits/4b10bb99399277544832847c0d6141bdd1ae8825
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2a699029f43a2d467b07fc42bea8fd975ffa766f.

hopefully this fixes building x86_64-darwin under emulation on aarch64-darwin
---
 pkgs/development/compilers/rust/rustc.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 5fd374160746..bb5bc1bb1d73 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -107,9 +107,6 @@ in stdenv.mkDerivation rec {
     "${setHost}.musl-root=${pkgsBuildHost.targetPackages.stdenv.cc.libc}"
   ] ++ optionals stdenv.targetPlatform.isMusl [
     "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
-  ] ++ optionals (stdenv.isDarwin && stdenv.isx86_64) [
-    # https://github.com/rust-lang/rust/issues/92173
-    "--set rust.jemalloc"
   ];
 
   # The bootstrap.py will generated a Makefile that then executes the build.
