From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Sat, 18 Jun 2022 13:26:20 +0000
Message-ID: <172660.c1159465063@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1159465063
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello. I just reinstalled NixOS. Can you please tell me how to install the nvidia-open driver? (a configuration example)

Just configure nvidia drivers as normal, then additionally set
`hardware.nvidia.open = true`
(And it would guarantee you a kernel panic)

If you REALLY want to test things out, use a kernel older than 5.3, or apply the patch below to your nixpkgs checkout
```
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -171,10 +171,7 @@ let
       mv etc/udev/hwdb.bin $out
     '';

-  compressFirmware = if config.boot.kernelPackages.kernelAtLeast "5.3" then
-    pkgs.compressFirmwareXz
-  else
-    id;
+  compressFirmware = id;

   # Udev has a 512-character limit for ENV{PATH}, so create a symlink
   # tree to work around this.
```
