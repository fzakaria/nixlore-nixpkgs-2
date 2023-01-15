From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zimg: broaden platforms
Date: Sun, 15 Jan 2023 21:31:51 +0000
Message-ID: <210989.patch.0b8a0e6638e7@nixpkgs.nixlore.dev>
In-Reply-To: <210989@nixpkgs.nixlore.dev>
References: <210989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210989/commits/0b8a0e6638e7f861c39cf3b4c3b791ed75cd14ff
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the README:

> Platforms: Microsoft Windows, POSIX

Tested building for FreeBSD.

(cherry picked from commit 735ab17d436b8ba68b2967969aa3d0e790bcacca)
---
 pkgs/development/libraries/zimg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zimg/default.nix b/pkgs/development/libraries/zimg/default.nix
index 475ebc7517e5..f7b0ab31d83c 100644
--- a/pkgs/development/libraries/zimg/default.nix
+++ b/pkgs/development/libraries/zimg/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     description = "Scaling, colorspace conversion and dithering library";
     homepage    = "https://github.com/sekrit-twc/zimg";
     license     = licenses.wtfpl;
-    platforms   = platforms.linux ++ platforms.darwin;
+    platforms   = with platforms; unix ++ windows;
     maintainers = with maintainers; [ rnhmjoj ];
   };
 }
