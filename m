From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix build on x86_64-darwin
Date: Fri, 07 Jul 2023 18:21:23 +0000
Message-ID: <242108.patch.b39481bc09a6@nixpkgs.nixlore.dev>
In-Reply-To: <242108@nixpkgs.nixlore.dev>
References: <242108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242108/commits/b39481bc09a6bede802f0bb7b805694ea9cf7f2d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/configure-flags.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index aa8ecc62e55a..accd08088c28 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -244,6 +244,11 @@ let
     ++ lib.optionals (langD) [
       "--with-target-system-zlib=yes"
     ]
+    # Clang 11 performs an optimization on x86_64 that is sensitive to the presence of debug info.
+    # This causes GCC to fail to bootstrap due to object file differences between stages 2 and 3.
+    ++ lib.optionals (targetPlatform.isDarwin && targetPlatform.isx86_64) [
+      "--with-as=${targetPackages.darwin.cctools-port}/bin/${targetPrefix}as"
+    ]
   ;
 
 in configureFlags
