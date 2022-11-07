From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rephrase to avoid mass-rebuild
Date: Mon, 07 Nov 2022 06:19:52 +0000
Message-ID: <199978.patch.8260aed123ea@nixpkgs.nixlore.dev>
In-Reply-To: <199978@nixpkgs.nixlore.dev>
References: <199978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199978/commits/8260aed123ea511cd10fb5a3385fe07cd12d349a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boehm-gc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
index 1a5924fbf55e..0e7a936b4c2a 100644
--- a/pkgs/development/libraries/boehm-gc/default.nix
+++ b/pkgs/development/libraries/boehm-gc/default.nix
@@ -32,14 +32,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   # this stanza can be dropped when a release fixes this issue:
   # https://github.com/ivmai/bdwgc/issues/376
-  makeFlags = lib.optionals (stdenv.hostPlatform.isPower64 &&
-                             lib.versionAtLeast finalAttrs.version "8.2.2")
-    [
+  makeFlags = if (stdenv.hostPlatform.isPower64 &&
+                  lib.versionAtLeast finalAttrs.version "8.2.2")
+    then [
       # do not use /proc primitives to track dirty bits; see:
       # https://github.com/ivmai/bdwgc/issues/479#issuecomment-1279687537
       # https://github.com/ivmai/bdwgc/blob/54522af853de28f45195044dadfd795c4e5942aa/include/private/gcconfig.h#L741
       "CFLAGS_EXTRA=-DNO_SOFT_VDB"
-    ];
+    ] else null;
 
   # `gctest` fails under emulation on aarch64-darwin
   doCheck = !(stdenv.isDarwin && stdenv.isx86_64);
