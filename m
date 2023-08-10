From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "nixos/malloc: add back maybe unnecessary line"
Date: Thu, 10 Aug 2023 01:08:55 +0000
Message-ID: <248247.patch.cef068f3b3b0@nixpkgs.nixlore.dev>
In-Reply-To: <248247@nixpkgs.nixlore.dev>
References: <248247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248247/commits/cef068f3b3b0a9fdd68c45adc6847220ab988727
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ed55524562e14131250b8362f47ccfe2d6e5a328.

Does not evaluate.
---
 nixos/modules/config/malloc.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index 3d70e091983b..043f78c8214e 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -97,7 +97,6 @@ in
   };
 
   config = mkIf (cfg.provider != "libc") {
-    boot.kernel.sysctl."vm.max_map_count" = mkIf (cfg.provider == "graphene-hardened") (mkDefault 1048576); # TODO: Default vm.max_map_count has been increased system-wide
     environment.etc."ld-nix.so.preload".text = ''
       ${providerLibPath}
     '';
