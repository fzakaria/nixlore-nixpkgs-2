From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgcc: build arm-{isa,cpu}.h for all 32-bit arm, not just armv7
Date: Wed, 16 Aug 2023 02:11:36 +0000
Message-ID: <249439.patch.dfb2f189af91@nixpkgs.nixlore.dev>
In-Reply-To: <249439@nixpkgs.nixlore.dev>
References: <249439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249439/commits/dfb2f189af91d608cbc686edb01fc04df73da1fd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported here:

  https://github.com/NixOS/nixpkgs/pull/247900#issuecomment-1679258061
---
 pkgs/development/libraries/gcc/libgcc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index e2fbf55876fa..c168113fa3c4 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -90,7 +90,7 @@ in stdenv.mkDerivation (finalAttrs: {
         insn-constants.h \
   '' + lib.optionalString stdenv.targetPlatform.isM68k ''
         sysroot-suffix.h \
-  '' + lib.optionalString stdenv.targetPlatform.isArmv7 ''
+  '' + lib.optionalString stdenv.targetPlatform.isAarch32 ''
         arm-isa.h \
         arm-cpu.h \
   '' + ''
