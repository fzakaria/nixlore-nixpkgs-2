From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Sun, 22 May 2022 02:31:54 +0000
Message-ID: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
With `unstable` channel, a recent upgrade failed to be rebuild.

The hardware is `raspberry PI 4b+ 8GB ram`

The originally working `configuration.nix` reports error.

The originally working `boot.loader.raspberryPi.uboot.enable=true;` cause an error
```
error: U-Boot is not yet supported on the raspberry pi 4.
```
Then I disabled this option and following error appears:
```
error: The option `system.build.installBootLoader' is defined multiple times.
       Only one bootloader can be enabled at a time. This requirement has not
       been checked until NixOS 22.05. Earlier versions defaulted to the last
       definition. Change your configuration to enable only one bootloader.

       Definition values:
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/loader/generic-extlinux-compatible': "/nix/store/1hcb8fv1g1jb9wz0rq7mki2pw626lgzf-extlinux-conf-builder.sh -g 20 -t 5 -c"
       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix': "/nix/store/f67axkyjwccq42bawqkg5rg7rhcns8gz-raspberrypi-builder.sh -c"
```
, which implies that I should not set `generic-extlinux-compatible.enable` here. Then I removed this line.
Then the `nixos-rebuild` succeeded, but the boatload no longer updates.

So the condition is that in recent upgrade cannot be applied to rpi4b+.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild boot --upgrade`, it complained about the `u-boot`
2. remove the `u-boot` option, it complained `extlinux` option
3. remove `extlinux` option, `nixos-rebuild boot` succeeded, but the boot loader cannot be changed, so that the upgrade cannot be applied.

### Expected behavior
A clear and concise description of what you expected to happen.
The new upgrade should be succeed

### Screenshots
If applicable, add screenshots to help explain your problem.
I attach the configuration.nix and the error messaged.
[with_uboot.txt](https://github.com/NixOS/nixpkgs/files/8748652/with_uboot.txt)
[without_uboot.txt](https://github.com/NixOS/nixpkgs/files/8748654/without_uboot.txt)
[configuration.txt](https://github.com/NixOS/nixpkgs/files/8748655/configuration.txt)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine), 21.11pre324423.34ad3ffe08a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-22.05pre378655.48037fd9042"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173948
