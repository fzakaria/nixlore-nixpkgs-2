From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mangohud: prefer wrapping with XDG_DATA_DIRS
Date: Sat, 19 Jun 2021 14:59:25 +0000
Message-ID: <127469.patch.1cce751a519d@nixpkgs.nixlore.dev>
In-Reply-To: <127469@nixpkgs.nixlore.dev>
References: <127469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127469/commits/1cce751a519df086e5fe34d13208cf864a65e6f6
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`XDG_DATA_DIRS` is what's used by Vulkan-Loader to search for MangoHud
when installed.
---
 pkgs/tools/graphics/mangohud/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 98e60058abc4..a69f8775f3b5 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -116,8 +116,7 @@ stdenv.mkDerivation rec {
   # Support overlaying Vulkan applications without requiring mangohud to be installed
   postFixup = ''
     wrapProgram "$out/bin/mangohud" \
-      --prefix VK_LAYER_PATH : "$out/share/vulkan/implicit_layer.d" \
-      --prefix VK_INSTANCE_LAYERS : VK_LAYER_MANGOHUD_overlay
+      --prefix XDG_DATA_DIRS : "$out/share"
   '';
 
   meta = with lib; {
