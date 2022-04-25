From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] gcc: make --with-long-double-format configurable by targetPlatform.gcc
Date: Mon, 25 Apr 2022 07:27:19 +0000
Message-ID: <170215.patch.29b395309fbd@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215/commits/29b395309fbd55626087ed60e319aa86e5b70264
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/platform-flags.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
index fc068c194d2b..111af8ed430d 100644
--- a/pkgs/development/compilers/gcc/common/platform-flags.nix
+++ b/pkgs/development/compilers/gcc/common/platform-flags.nix
@@ -1,7 +1,8 @@
 { lib, targetPlatform }:
 
 let
-  p =  targetPlatform.gcc or {}
+  gcc = targetPlatform.gcc or {};
+  p =  gcc
     // targetPlatform.parsed.abi;
 in lib.concatLists [
   (lib.optional (!targetPlatform.isx86_64 && p ? arch) "--with-arch=${p.arch}") # --with-arch= is unknown flag on x86_64
@@ -15,6 +16,6 @@ in lib.concatLists [
     # powerpc64; see musl/arch/powerpc64/bits/float.h
     (lib.optionals (!targetPlatform.isMusl) [
       "--with-long-double-128"
-      "--with-long-double-format=ieee"
+      "--with-long-double-format=${gcc.long-double-format or "ieee"}"
     ]))
 ]
