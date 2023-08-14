From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/iso-image: Re-enable graphics mode
Date: Mon, 14 Aug 2023 23:52:50 +0000
Message-ID: <249218.patch.d64b03a33913@nixpkgs.nixlore.dev>
In-Reply-To: <249218@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218/commits/d64b03a339138394917e9ce224895077560918ff
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which ***anyway*** was not disabled correctly. Following changes will
actually disable it.

What this did was disable the "themed" menu driver, but still continued
relying on the gfxterm infra, which in itself is why things were ugly
and weird.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 38e0f1755e70..2be7020cb8b2 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -713,7 +713,7 @@ in
     };
 
     isoImage.graphicalGrub = mkOption {
-      default = false;
+      default = true;
       type = types.bool;
       example = true;
       description = lib.mdDoc ''
