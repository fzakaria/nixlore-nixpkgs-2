From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] libgcc: make needed architecture-specific targets if isM68k
Date: Tue, 08 Aug 2023 09:37:03 +0000
Message-ID: <247900.patch.c0e4121ba537@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900/commits/c0e4121ba537c10ef0a5132777bb35ae94735658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gcc/libgcc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index e3ae86d21eef..afc42bccfb53 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -88,6 +88,9 @@ in stdenv.mkDerivation (finalAttrs: {
         tm.h \
         options.h \
         insn-constants.h \
+  '' + lib.optionalString stdenv.targetPlatform.isM68k ''
+        sysroot-suffix.h \
+  '' + ''
         insn-modes.h
     )
     mkdir -p "$buildRoot/gcc/include"
