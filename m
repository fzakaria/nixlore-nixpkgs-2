From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] swift: pin to llvmPackages_14
Date: Sat, 28 Jan 2023 18:42:09 +0000
Message-ID: <213202.patch.693a1b5d6726@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202/commits/693a1b5d6726896f6c12e9f182ace9c61446c5cc
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some swiftPackages cannot be built with LLVM15 on aarch64-darwin for
now:

> Latest run: https://hydra.nixos.org/eval/1792520?compare=1792488#tabs-now-fail

> It looks like all of the remaining (38) failures can be traced back to:

> swiftPackages.XCTest on aarch64-darwin (seems to have timed out but there's no log output..)
> edit: when building locally this (or swift anyways) does fail to build
> swiftPackages.swift-unwrapped on x86_64-darwin: log here, missing intrinsics for __builtin_elementwise_add_sat/__builtin_elementwise_sub_sat
---
 pkgs/development/compilers/swift/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index e8eb4d738ca9..253cf5d18a20 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -2,7 +2,8 @@
 , pkgs
 , newScope
 , darwin
-, llvmPackages_latest
+# See: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1483644798
+, llvmPackages_14
 , overrideCC
 }:
 
@@ -23,12 +24,12 @@ let
     # currently closest to the official Swift builds.
     clang = if pkgs.stdenv.isDarwin
       then
-        llvmPackages_latest.clang.override rec {
+        llvmPackages_14.clang.override rec {
           libc = apple_sdk.Libsystem;
           bintools = pkgs.bintools.override { inherit libc; };
         }
       else
-        llvmPackages_latest.clang;
+        llvmPackages_14.clang;
 
     # Overrides that create a useful environment for swift packages, allowing
     # packaging with `swiftPackages.callPackage`. These are similar to
