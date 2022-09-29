From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/iso-image: Fix eval
Date: Thu, 29 Sep 2022 10:24:10 +0000
Message-ID: <193495.patch.f34135a73bd8@nixpkgs.nixlore.dev>
In-Reply-To: <193495@nixpkgs.nixlore.dev>
References: <193495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193495/commits/f34135a73bd8ccc4a6e56981838feb5375c5011f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 8b8786cd3728..894b114bf89c 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -41,6 +41,12 @@ let
     buildMenuAdditionalParamsGrub2 config ""
   ;
 
+  targetArch =
+    if config.boot.loader.grub.forcei686 then
+      "ia32"
+    else
+      pkgs.stdenv.hostPlatform.efiArch;
+
   /**
    * Given a `config` and params to add to `params`, build a set of default options.
    * Use this one when creating a variant (e.g. hidpi)
@@ -54,12 +60,6 @@ let
       initrd = "/boot/initrd";
     };
 
-  targetArch =
-    if config.boot.loader.grub.forcei686 then
-      "ia32"
-    else
-      stdenv.hostPlatform.efiArch;
-
   in
     menuBuilderGrub2
     finalCfg
