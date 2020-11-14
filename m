From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] llvmPackages_11.clang-unwrapped: Inherit clang-tools-extra_src
Date: Sat, 14 Nov 2020 09:45:58 +0000
Message-ID: <103788.patch.4735c9a4c26c@nixpkgs.nixlore.dev>
In-Reply-To: <103788@nixpkgs.nixlore.dev>
References: <103788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103788/commits/4735c9a4c26c4ce13d6bfddcf1ee1ac8d0535fe3
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that it can be accessed via llvmPackages_11.clang-unwrapped.clang-tools-extra_src
(e.g. useful for nix-prefetch-url).

(cherry picked from commit 72cc4d2f0a80fdf183bb8a23f75de553a0b81b78)
---
 pkgs/development/compilers/llvm/11/clang/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/11/clang/default.nix b/pkgs/development/compilers/llvm/11/clang/default.nix
index 3aa3ba0ee46a..53292ef844b2 100644
--- a/pkgs/development/compilers/llvm/11/clang/default.nix
+++ b/pkgs/development/compilers/llvm/11/clang/default.nix
@@ -9,6 +9,7 @@ let
     inherit version;
 
     src = fetch "clang" "1p64l5a3x55118nyms1805qbk3r9w37nz1rb7xvbgc9fmyzaffay";
+    inherit clang-tools-extra_src;
 
     unpackPhase = ''
       unpackFile $src
