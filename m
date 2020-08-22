From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/initrd: make compression options public
Date: Sat, 22 Aug 2020 16:40:20 +0000
Message-ID: <96005.patch.bd01069b0ed4@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005/commits/bd01069b0ed499b6d1ec86678fe6f3912b0460db
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index d1a3406e1b66..b0170bbe37c3 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -512,7 +512,6 @@ in
     };
 
     boot.initrd.compressor = mkOption {
-      internal = true;
       default = "gzip";
       type = types.enum [ "cat" "gzip" "bzip2" "xz" "lz4" "lzop" "zstd" ];
       description = "The compressor to use on the initrd image.";
@@ -520,7 +519,6 @@ in
     };
 
     boot.initrd.compressorArgs = mkOption {
-      internal = true;
       default = [];
       type = types.listOf types.str;
       description = "Arguments to pass to the compressor for the initrd image.";
