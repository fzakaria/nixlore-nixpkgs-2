From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "llvm_12: disable failing 'DebugInfo/X86/vla-multi.ll' on armv7l"
Date: Thu, 22 Jul 2021 13:30:12 +0000
Message-ID: <131078.patch.8dac270302a6@nixpkgs.nixlore.dev>
In-Reply-To: <131078@nixpkgs.nixlore.dev>
References: <131078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131078/commits/8dac270302a61b8d46aef2c8ff99fb59793db99f
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 68bc5b42240c796849212757008b1320acd04670.

9a761a4fc8f0b07c6162e334b34c69ddd9c754e8 removes 'DebugInfo/X86/vla-multi.ll' on all platforms.
---
 pkgs/development/compilers/llvm/12/llvm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
index 361c6798385d..7ac5031c36bb 100644
--- a/pkgs/development/compilers/llvm/12/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/12/llvm/default.nix
@@ -98,7 +98,6 @@ in stdenv.mkDerivation (rec {
     rm test/DebugInfo/X86/convert-debugloc.ll
     rm test/DebugInfo/X86/convert-inlined.ll
     rm test/DebugInfo/X86/convert-linked.ll
-    rm test/DebugInfo/X86/vla-multi.ll
     rm test/tools/dsymutil/X86/op-convert.test
   '' + optionalString (stdenv.hostPlatform.system == "armv6l-linux") ''
     # Seems to require certain floating point hardware (NEON?)
