From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 4 GPU acceleration support
Date: Wed, 12 May 2021 13:48:26 +0000
Message-ID: <122726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122726
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [the original RPi4 issue](https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-741335632) there's a NixOS module snippet to configure GPU support:

```
{ config, pkgs, ...}:
{
  hardware.opengl = {
    enable = true;
    setLdLibraryPath = true;
    package = pkgs.mesa_drivers;
  };
  hardware.deviceTree = {
    kernelPackage = pkgs.linux_rpi4;
    overlays = [ "${pkgs.device-tree_rpi.overlays}/vc4-fkms-v3d.dtbo" ];
  };
}
```

Unfortunately it fails to build currently with error `FDT_ERR_NOTFOUND`. 

https://github.com/NixOS/nixpkgs/pull/79370 discusses what's the culprit and there's a patch for nixpkgs that could be adapted and tested: https://github.com/kwohlfahrt/nixpkgs/commit/7ba456e500addef74ca30f7bcefecbef1f94ae96

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122726
