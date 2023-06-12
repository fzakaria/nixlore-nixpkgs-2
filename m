From: "Nathan Ringo" <nathan@remexre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-extension-layer: fix setup hook when XDG_DATA_DIRS unset
Date: Mon, 12 Jun 2023 07:35:48 +0000
Message-ID: <237305.patch.471ee27e4e07@nixpkgs.nixlore.dev>
In-Reply-To: <237305@nixpkgs.nixlore.dev>
References: <237305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237305/commits/471ee27e4e07eb4364da170671b1ec8d72389b0f
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, an error would occur in set -e environments.
---
 pkgs/tools/graphics/vulkan-extension-layer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/vulkan-extension-layer/default.nix b/pkgs/tools/graphics/vulkan-extension-layer/default.nix
index 81e2f329d1b5..0b59c451ff89 100644
--- a/pkgs/tools/graphics/vulkan-extension-layer/default.nix
+++ b/pkgs/tools/graphics/vulkan-extension-layer/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   # Help vulkan-loader find the validation layers
   setupHook = writeText "setup-hook" ''
-    export XDG_DATA_DIRS=@out@/share:$XDG_DATA_DIRS
+    addToSearchPath XDG_DATA_DIRS @out@/share
   '';
 
   # Tests are not for gpu-less and headless environments
