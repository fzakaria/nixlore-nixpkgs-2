From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] llvmPackages_15.openmp: add a missing darwin check dependency
Date: Sat, 28 Jan 2023 06:56:12 +0000
Message-ID: <213092.patch.cd567ce2bcb4@nixpkgs.nixlore.dev>
In-Reply-To: <213092@nixpkgs.nixlore.dev>
References: <213092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213092/commits/cd567ce2bcb4e4181ba0902e85f52553c6b212b7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tests still don't all pass so `doCheck` is still disabled

(cherry picked from commit 8f16b4be50aed6d9497f0bfa1f4456f869b4994d)
---
 pkgs/development/compilers/llvm/15/openmp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/llvm/15/openmp/default.nix b/pkgs/development/compilers/llvm/15/openmp/default.nix
index 52aeb4bd9800..d51335436ad2 100644
--- a/pkgs/development/compilers/llvm/15/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/15/openmp/default.nix
@@ -11,6 +11,7 @@
 , clang-unwrapped
 , perl
 , pkg-config
+, xcbuild
 , version
 }:
 
@@ -39,6 +40,8 @@ stdenv.mkDerivation rec {
     (if stdenv.buildPlatform == stdenv.hostPlatform then llvm else targetLlvm)
   ];
 
+  nativeCheckInputs = lib.optional stdenv.hostPlatform.isDarwin xcbuild.xcrun;
+
   # Unsup:Pass:XFail:Fail
   # 26:267:16:8
   doCheck = false;
