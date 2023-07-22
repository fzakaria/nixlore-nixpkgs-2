From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/lib/utils: add `enabledBootloader`
Date: Sat, 22 Jul 2023 20:41:18 +0000
Message-ID: <244907.patch.d347407f5337@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/d347407f5337ab06bbc98fb6d8ae7f82be3941dd
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a helper to derive which bootloader is enabled, while avoiding
any deprecation notice or wrong structures, e.g. `boot.loader.timeout`
---
 nixos/lib/utils.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 9b0976715e2d..e24b3f510a49 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -236,5 +236,14 @@ rec {
   };
 
   /* Build a bootloader set of options */
-  mkLoaderOption = import ./make-loader-options.nix { inherit lib; };
+  mkBootLoaderOption = import ./make-bootloader-options.nix { inherit lib; };
+
+  /* This will detect if a bootloader is enabled
+   * without triggering deprecation notices     */
+  enabledBootloader = bootLoaderConfig: name: value:
+  let
+    option = bootLoaderConfig.${name}.enable or null;
+    acceptableBootloader = if option == null then false else option.definitions != [];
+  in
+  acceptableBootloader && value.enable;
 }
