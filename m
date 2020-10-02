From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/device-tree: fix cross compilation for _rpi kernels
Date: Fri, 02 Oct 2020 11:10:55 +0000
Message-ID: <99378.patch.7176732c999a@nixpkgs.nixlore.dev>
In-Reply-To: <99378@nixpkgs.nixlore.dev>
References: <99378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99378/commits/7176732c999a99e40801c4900c9efe51ad9d3c3e
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/device-tree.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index e0ab37bca63a..67b27ee5922e 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -62,17 +62,17 @@ let
   # this requires kernel package
   dtbsWithSymbols = pkgs.stdenv.mkDerivation {
     name = "dtbs-with-symbols";
-    inherit (cfg.kernelPackage) src nativeBuildInputs depsBuildBuild;
+    inherit (cfg.kernelPackage) src nativeBuildInputs depsBuildBuild makeFlags;
     patches = map (patch: patch.patch) cfg.kernelPackage.kernelPatches;
     buildPhase = ''
       patchShebangs scripts/*
       substituteInPlace scripts/Makefile.lib \
         --replace 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget))' 'DTC_FLAGS += $(DTC_FLAGS_$(basetarget)) -@'
-      make ${pkgs.stdenv.hostPlatform.platform.kernelBaseConfig} ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
-      make dtbs ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
+      make $makeFlags "''${makeFlagsArray[@]}" ${pkgs.stdenv.hostPlatform.platform.kernelBaseConfig}
+      make $makeFlags "''${makeFlagsArray[@]}" dtbs
     '';
     installPhase = ''
-      make dtbs_install INSTALL_DTBS_PATH=$out/dtbs  ARCH="${pkgs.stdenv.hostPlatform.platform.kernelArch}"
+      make $makeFlags "''${makeFlagsArray[@]}" dtbs_install INSTALL_DTBS_PATH=$out/dtbs
     '';
   };
 
