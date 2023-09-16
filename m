From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] buildUBoot: support EFI variable seeding
Date: Sat, 16 Sep 2023 02:07:32 +0000
Message-ID: <255404.patch.68334e679484@nixpkgs.nixlore.dev>
In-Reply-To: <255404@nixpkgs.nixlore.dev>
References: <255404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255404/commits/68334e6794849cb37c18cde030ec92ede8742a0b
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now possible to pass a EFI variable seed to the buildUBoot.
---
 pkgs/misc/uboot/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 1ccc7e894cff..4a3f03cd4dce 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -39,6 +39,7 @@ let
   , pythonScriptsToInstall ? { }
   , installDir ? "$out"
   , defconfig
+  , efiVariableSeed ? null
   , extraConfig ? ""
   , extraPatches ? []
   , extraMakeFlags ? []
@@ -108,6 +109,10 @@ let
       make ${defconfig}
 
       cat $extraConfigPath >> .config
+      ${lib.optionalString (efiVariableSeed != null) ''
+        echo "CONFIG_EFI_VARIABLES_PRESEED=y" >> .config
+        cp ${efiVariableSeed} ubootefi.var
+      ''}
 
       runHook postConfigure
     '';
