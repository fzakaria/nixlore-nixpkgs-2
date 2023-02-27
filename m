From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang_15: mark hardeningUnsupportedFlags fortify3
Date: Mon, 27 Feb 2023 20:55:45 +0000
Message-ID: <218676.patch.8c65972b9eeb@nixpkgs.nixlore.dev>
In-Reply-To: <218676@nixpkgs.nixlore.dev>
References: <218676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218676/commits/8c65972b9eeb481036a9d8b94e2053b2519a6b81
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port of 74ea4fe24fb ("llvm*Packages.clang: mark
hardeningUnsupportedFlags fortify3").
---
 pkgs/development/compilers/llvm/15/clang/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
index b0671150a7bd..4fe220545e10 100644
--- a/pkgs/development/compilers/llvm/15/clang/default.nix
+++ b/pkgs/development/compilers/llvm/15/clang/default.nix
@@ -87,8 +87,9 @@ let
     '';
 
     passthru = {
-      isClang = true;
       inherit libllvm;
+      isClang = true;
+      hardeningUnsupportedFlags = [ "fortify3" ];
     };
 
     meta = llvm_meta // {
