From: "Sebastian Zivota" <loewenheim@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vulkan-validation-layers: Remove setupHook
Date: Sun, 06 Dec 2020 18:46:02 +0000
Message-ID: <106085.patch.c49682869b00@nixpkgs.nixlore.dev>
In-Reply-To: <106085@nixpkgs.nixlore.dev>
References: <106085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106085/commits/c49682869b001f2b1b69f91d440de991a788d5fc
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vulkan-validation-layers/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
index f9be1746addd..b24a50ea85ef 100644
--- a/pkgs/development/tools/vulkan-validation-layers/default.nix
+++ b/pkgs/development/tools/vulkan-validation-layers/default.nix
@@ -86,12 +86,6 @@ stdenv.mkDerivation rec {
     "-DBUILD_LAYER_SUPPORT_FILES=ON"
   ];
 
-  # Help vulkan-loader find the validation layers
-  setupHook = writeText "setup-hook" ''
-    addToSearchPath XDG_DATA_DIRS @out@/share
-    export XDG_DATA_DIRS
-  '';
-
   # Include absolute paths to layer libraries in their associated
   # layer definition json files.
   patchPhase = ''
