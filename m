From: "dram" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/device-tree: Use configfile when building dtbs
Date: Mon, 11 Jul 2022 08:08:26 +0000
Message-ID: <181063.patch.27606b3fb60b@nixpkgs.nixlore.dev>
In-Reply-To: <181063@nixpkgs.nixlore.dev>
References: <181063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181063/commits/27606b3fb60b346ced4d190285e73aeacea5aa17
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We rebuild dtbs for applying overlays, but some of the dtbs are enabled
by configs. Use kernelPackage.configfile instead of to ensure that these
dtbs work with overlays.
---
 nixos/modules/hardware/device-tree.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 5a8a8e27bee1..7ee27025eb71 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -65,7 +65,8 @@ let
       patchShebangs scripts/*
       substituteInPlace scripts/Makefile.lib \
         --replace 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget))' 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget)) -@'
-      make ${pkgs.stdenv.hostPlatform.linux-kernel.baseConfig} ARCH="${pkgs.stdenv.hostPlatform.linuxArch}"
+      ln -sv ${cfg.kernelPackage.configfile} .config
+      make oldconfig ARCH="${pkgs.stdenv.hostPlatform.linuxArch}"
       make dtbs ARCH="${pkgs.stdenv.hostPlatform.linuxArch}"
     '';
     installPhase = ''
