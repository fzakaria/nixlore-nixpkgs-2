From: =?utf-8?q?Hl=C3=B6=C3=B0ver_Sigur=C3=B0sson?= <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] adding myself as maintainer and adding -j cores makeflag
Date: Sun, 14 Feb 2021 08:11:59 +0000
Message-ID: <113093.patch.aed5bf4bfa2a@nixpkgs.nixlore.dev>
In-Reply-To: <113093@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093/commits/aed5bf4bfa2a0c33997b0abe483115dbe9a4cfde
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/mbp-modules/mbp2018-bridge-drv/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
index 204f21a5e9ee..3364d6bdbb74 100644
--- a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
+++ b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
-      M=$(pwd) modules
+      -j$NIX_BUILD_CORES M=$(pwd) modules
   '';
 
   installPhase = ''
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/MCMrARM/mbp2018-bridge-drv";
     license = lib.licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.hlolli ];
   };
 }
