From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/top-level: add kernel version
Date: Thu, 25 Feb 2021 12:06:15 +0000
Message-ID: <114351.patch.a30413cd22d9@nixpkgs.nixlore.dev>
In-Reply-To: <114351@nixpkgs.nixlore.dev>
References: <114351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114351/commits/a30413cd22d95298bf14b7461ab9ea7ff6a82083
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index b0f77ca3fb8d..c9d73780f55c 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -24,7 +24,8 @@ let
 
   systemBuilder =
     let
-      kernelPath = "${config.boot.kernelPackages.kernel}/" +
+      kernel = config.boot.kernelPackages.kernel;
+      kernelPath = "${kernel}/" +
         "${config.system.boot.loader.kernelFile}";
       initrdPath = "${config.system.build.initialRamdisk}/" +
         "${config.system.boot.loader.initrdFile}";
@@ -42,6 +43,7 @@ let
 
         ln -s ${kernelPath} $out/kernel
         ln -s ${config.system.modulesTree} $out/kernel-modules
+        echo -n ${kernel.version} > $out/kernel-version
         ${optionalString (config.hardware.deviceTree.package != null) ''
           ln -s ${config.hardware.deviceTree.package} $out/dtbs
         ''}
