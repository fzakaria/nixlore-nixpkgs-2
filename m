From: "Gregor Pogacnik" <1640719+fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] malloc: scudo allocator - remove hardcoded x86_64
Date: Mon, 28 Jun 2021 13:13:42 +0000
Message-ID: <128504.patch.40983788ec6e@nixpkgs.nixlore.dev>
In-Reply-To: <128504@nixpkgs.nixlore.dev>
References: <128504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128504/commits/40983788ec6e31ddf5ed9b0588d9b91b0d027e07
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/malloc.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index fc35993b5a81..be7c0a2d0617 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -3,6 +3,7 @@ with lib;
 
 let
   cfg = config.environment.memoryAllocator;
+  arch = pkgs.stdenv.hostPlatform.uname.processor;
 
   # The set of alternative malloc(3) providers.
   providers = {
@@ -23,7 +24,7 @@ let
     };
 
     scudo = {
-      libPath = "${pkgs.llvmPackages_latest.compiler-rt}/lib/linux/libclang_rt.scudo-x86_64.so";
+      libPath = "${pkgs.llvmPackages_latest.compiler-rt}/lib/linux/libclang_rt.scudo-${arch}.so";
       description = ''
         A user-mode allocator based on LLVM Sanitizer’s CombinedAllocator,
         which aims at providing additional mitigations against heap based
