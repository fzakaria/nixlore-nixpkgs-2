From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sd-image-aarch64 should respect boot.loader.raspberrypi.* options
Date: Tue, 16 Nov 2021 00:00:35 +0000
Message-ID: <146199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146199
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building an sd-image for the raspberrypi (3B in my case) by including the file `<nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64.nix>` in a configuration that also sets any of the `boot.loader.raspberrypi.*` has unexpected results.

### Steps To Reproduce
Steps to reproduce the behavior:
1. build with configuration
```nix
{ config, ... }:

{
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-aarch64.nix>
  ];

  boot.loader.raspberryPi = {
      enable = true;
      uboot.enable = false;
      version = 3;
  };
  
}
```
### Expected behavior
The `FIRMWARE` partition of the generated image should contain a boot loader matching the configuration given above. In this case:
- u-boot is NOT installed
- `config.txt` contains `kernel=kernel.img`

### Additional context
I cross-compiled and pre-configured an image for the raspberrypi. It took quite some time until I figured out that the `boot.loader.raspberryPi.*` options were ignored. I think the sd-image should respect those settings.

I've started work on a patch. Since it wouldn't be completely backwards compatible (options that are currently being ignored would suddenly be respected) I wanted to start a discussion before finishing this up. Would a warning be a good way to deal with this? How is this generally handled?

 This would also need transformation of the enum `boot.loader.raspberryPi.version` into a list and corresponding adaptions in the builder. This brings up the question, whether the builder should prevent incompatible combinations (e.g. an image for both raspberrypi 2 and 4)

### Notify maintainers
@tkerber @bkchr @lopsided98

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146199
