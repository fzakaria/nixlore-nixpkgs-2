From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ucg: mark as broken on Darwin
Date: Thu, 13 Apr 2023 03:21:37 +0000
Message-ID: <225962.patch.471893f9ad81@nixpkgs.nixlore.dev>
In-Reply-To: <225962@nixpkgs.nixlore.dev>
References: <225962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225962/commits/471893f9ad81e9cf650c3367154a3513cd6577df
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ucg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/ucg/default.nix b/pkgs/tools/text/ucg/default.nix
index b9fa7912b39d..5ecb9c747c48 100644
--- a/pkgs/tools/text/ucg/default.nix
+++ b/pkgs/tools/text/ucg/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.unix;
-    broken = stdenv.isAarch64; # cpuid.h: no such file or directory
+    broken = stdenv.isAarch64 || stdenv.isDarwin;
   };
 })
 # TODO: report upstream
