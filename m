From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix build when there are no `$out/lib/libVkLayer*` files
Date: Mon, 12 Jun 2023 10:37:53 +0000
Message-ID: <237333.patch.98c9ae0a5330@nixpkgs.nixlore.dev>
In-Reply-To: <237333@nixpkgs.nixlore.dev>
References: <237333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237333/commits/98c9ae0a5330682620f8413550697755f7de06d5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the `nullglob` workaround to yet another `mv -t`
line in mesa's `installPhase` in order to fix the build on platforms
(like powerpc64le) where no `$out/lib/libVkLayer*` files are
produced.
---
 pkgs/development/libraries/mesa/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 38afcd174db3..d64b7ecd678a 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -288,7 +288,9 @@ self = stdenv.mkDerivation {
     mkdir -p $osmesa/lib
     mv -t $osmesa/lib/ $out/lib/libOSMesa*
   '' + lib.optionalString (vulkanLayers != []) ''
-    mv -t $drivers/lib $out/lib/libVkLayer*
+    if [ -n "$(shopt -s nullglob; echo "$out/lib/libVkLayer"*)" ]; then
+      mv -t $drivers/lib $out/lib/libVkLayer*
+    fi
     for js in $drivers/share/vulkan/{im,ex}plicit_layer.d/*.json; do
       substituteInPlace "$js" --replace '"libVkLayer_' '"'"$drivers/lib/libVkLayer_"
     done
