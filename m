From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.liquidtux: set meta.broken
Date: Sun, 09 Jan 2022 19:27:38 +0000
Message-ID: <154179.patch.d559444ece1e@nixpkgs.nixlore.dev>
In-Reply-To: <154179@nixpkgs.nixlore.dev>
References: <154179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154179/commits/d559444ece1e0403a6278e482cb63112c618d635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids Hydra (and others) attempting builds that would fail.
https://github.com/NixOS/nixpkgs/pull/150997#issuecomment-998686413
---
 pkgs/os-specific/linux/liquidtux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/liquidtux/default.nix b/pkgs/os-specific/linux/liquidtux/default.nix
index a306135f73b0..317801bb3cdd 100644
--- a/pkgs/os-specific/linux/liquidtux/default.nix
+++ b/pkgs/os-specific/linux/liquidtux/default.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     platforms = [ "x86_64-linux" "i686-linux" ];
     maintainers = with maintainers; [ nickhu ];
+    broken = lib.versionOlder kernel.version "5.10";
   };
 }
