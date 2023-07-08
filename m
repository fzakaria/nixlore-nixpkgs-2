From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "gcc: fix build on x86_64-darwin"
Date: Sat, 08 Jul 2023 06:20:43 +0000
Message-ID: <242202.patch.937f472e92ac@nixpkgs.nixlore.dev>
In-Reply-To: <242202@nixpkgs.nixlore.dev>
References: <242202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242202/commits/937f472e92ac60d2a7e155ef61c7f86eb7b4ef2b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b39481bc09a6bede802f0bb7b805694ea9cf7f2d.
---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index accd08088c28..aa8ecc62e55a 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -244,11 +244,6 @@ let
     ++ lib.optionals (langD) [
       "--with-target-system-zlib=yes"
     ]
-    # Clang 11 performs an optimization on x86_64 that is sensitive to the presence of debug info.
-    # This causes GCC to fail to bootstrap due to object file differences between stages 2 and 3.
-    ++ lib.optionals (targetPlatform.isDarwin && targetPlatform.isx86_64) [
-      "--with-as=${targetPackages.darwin.cctools-port}/bin/${targetPrefix}as"
-    ]
   ;
 
 in configureFlags
