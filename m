From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] rustc: fix build on x86_64-darwin with 11.0 SDK
Date: Sun, 10 Jul 2022 04:54:22 +0000
Message-ID: <180931.patch.a37f6554eaca@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931/commits/a37f6554eacafaa48a8126a5a49ee7bf29c74b8c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index a996f987bed6..25b8df6d6141 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -100,7 +100,7 @@ in stdenv.mkDerivation rec {
     "${setHost}.musl-root=${pkgsBuildHost.targetPackages.stdenv.cc.libc}"
   ] ++ optionals stdenv.targetPlatform.isMusl [
     "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
-  ] ++ optionals (stdenv.isDarwin && stdenv.isx86_64) [
+  ] ++ optionals (stdenv.isDarwin && stdenv.isx86_64 && (lib.versionOlder stdenv.targetPlatform.darwinSdkVersion "11.0")) [
     # https://github.com/rust-lang/rust/issues/92173
     "--set rust.jemalloc"
   ];
