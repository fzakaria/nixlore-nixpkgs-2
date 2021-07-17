From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_1[12].llvm: Disable LBR checks for x64_64
Date: Sat, 17 Jul 2021 20:48:17 +0000
Message-ID: <130495.patch.4eaec5a0cee4@nixpkgs.nixlore.dev>
In-Reply-To: <130495@nixpkgs.nixlore.dev>
References: <130495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130495/commits/4eaec5a0cee450946f88f0f2b8dcd63826c4cd1d
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package can not compiled on AMD Zen2 architecture.
---
 pkgs/development/compilers/llvm/11/llvm/default.nix | 1 +
 pkgs/development/compilers/llvm/12/llvm/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/11/llvm/default.nix b/pkgs/development/compilers/llvm/11/llvm/default.nix
index 192cacd6510c..ce50e4c765f9 100644
--- a/pkgs/development/compilers/llvm/11/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/11/llvm/default.nix
@@ -19,6 +19,7 @@
 , enablePFM ? !(stdenv.isDarwin
   || stdenv.isAarch64 # broken for Ampere eMAG 8180 (c2.large.arm on Packet) #56245
   || stdenv.isAarch32 # broken for the armv7l builder
+  || stdenv.isx86_64 # broken for AMD Zen2: https://bugs.llvm.org/show_bug.cgi?id=48918
 )
 , enablePolly ? false # TODO should be on by default
 }:
diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
index 361c6798385d..67fda3fc89b0 100644
--- a/pkgs/development/compilers/llvm/12/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/12/llvm/default.nix
@@ -19,6 +19,7 @@
 , enablePFM ? !(stdenv.isDarwin
   || stdenv.isAarch64 # broken for Ampere eMAG 8180 (c2.large.arm on Packet) #56245
   || stdenv.isAarch32 # broken for the armv7l builder
+  || stdenv.isx86_64 # broken for AMD Zen2: https://bugs.llvm.org/show_bug.cgi?id=48918
 )
 , enablePolly ? false
 }:
