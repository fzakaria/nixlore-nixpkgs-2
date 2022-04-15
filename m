From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vulkan-utils: init at 0.5.7
Date: Fri, 15 Apr 2022 13:51:54 +0000
Message-ID: <168787.patch.864b23a4f915@nixpkgs.nixlore.dev>
In-Reply-To: <168787@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787/commits/864b23a4f91513fe3af4525cdff58192b68e8f30
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02305c098bd3..0cca34ccb165 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7462,9 +7462,7 @@ with pkgs;
 
   hwinfo = callPackage ../tools/system/hwinfo { };
 
-  hw-probe = perlPackages.callPackage ../tools/system/hw-probe {
-    vulkan-utils = haskell.lib.compose.justStaticExecutables haskellPackages.vulkan-utils;
-  };
+  hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
 
   hybridreverb2 = callPackage ../applications/audio/hybridreverb2 {
     stdenv = gcc8Stdenv;
@@ -21876,6 +21874,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
   };
   vulkan-tools-lunarg = callPackage ../tools/graphics/vulkan-tools-lunarg { };
+  vulkan-utils = haskell.lib.compose.justStaticExecutables haskellPackages.vulkan-utils;
   vulkan-validation-layers = callPackage ../development/tools/vulkan-validation-layers { };
 
   vxl = callPackage ../development/libraries/vxl { };
