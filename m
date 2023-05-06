From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] llvmPackages_16: Drop platforms.{power,s390x} from meta.platforms
Date: Sat, 06 May 2023 12:01:37 +0000
Message-ID: <230327.patch.cf48cb9f0df5@nixpkgs.nixlore.dev>
In-Reply-To: <230327@nixpkgs.nixlore.dev>
References: <230327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230327/commits/cf48cb9f0df5c9cac5ac2e0bb8ecccb351ea377f
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code is backported from nixos-unstable (2c627d9c7022) and the power
platform isn't defined/supported on NixOS 22.11 yet, e.g.:
```
$ nix-instantiate -A llvmPackages_16
error: attribute 'power' missing

       at /home/michael/nixpkgs/worktrees/22.11/pkgs/development/compilers/llvm/16/default.nix:96:7:

           95|       lib.platforms.mips ++
           96|       lib.platforms.power ++
             |       ^
           97|       lib.platforms.riscv ++
(use '--show-trace' to show detailed location information)
```
---
 pkgs/development/compilers/llvm/16/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/default.nix b/pkgs/development/compilers/llvm/16/default.nix
index 1304ef2bdbc0..f035e1a2963f 100644
--- a/pkgs/development/compilers/llvm/16/default.nix
+++ b/pkgs/development/compilers/llvm/16/default.nix
@@ -93,9 +93,7 @@ in let
       lib.platforms.arm ++
       lib.platforms.m68k ++
       lib.platforms.mips ++
-      lib.platforms.power ++
       lib.platforms.riscv ++
-      lib.platforms.s390x ++
       lib.platforms.wasi ++
       lib.platforms.x86;
   };
