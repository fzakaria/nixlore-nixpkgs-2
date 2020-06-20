From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] apple: enable facetimehd if allowUnfree = true
Date: Sat, 20 Jun 2020 11:10:37 +0000
Message-ID: <91160.patch.5a1a527f1600@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/5a1a527f1600d5132d255423cd2238e33c32ff5b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 apple/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/apple/default.nix b/apple/default.nix
index 6fa8e5de705f..903588360eca 100644
--- a/apple/default.nix
+++ b/apple/default.nix
@@ -1,5 +1,6 @@
-{ lib, ... }:
+{ config, lib, ... }:
 
 {
+  hardware.facetimehd.enable = lib.mkDefault (config.nixpkgs.config.allowUnfree or false);
   services.mbpfan.enable = lib.mkDefault true;
 }
