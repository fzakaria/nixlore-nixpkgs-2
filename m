From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Thu, 17 Nov 2022 21:11:47 +0000
Message-ID: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I wanted to switch to systemd-boot from GRUB but, upon activating the generation, I was met with the following message:
```
systemd-boot not installed in ESP.
No default/fallback boot loader installed in ESP.
Traceback (most recent call last):
  File "/nix/store/vi82fnapgkq97w3kbl7lwb4g6dh6pmcm-systemd-boot", line 315, in <module>
    main()
  File "/nix/store/vi82fnapgkq97w3kbl7lwb4g6dh6pmcm-systemd-boot", line 256, in main
    raise Exception("could not find any previously installed systemd-boot")
Exception: could not find any previously installed systemd-boot
warning: error(s) occurred while switching to the new configuration
```
This can be reproduced by removing the state from `/boot` and re-activating your generation.

The cause is here:
https://github.com/NixOS/nixpkgs/blob/ee4d3df08b1c79e7608064741a6e07ebc1b6f197/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L221-L257

It makes the script raise an exception and fail if `NIXOS_INSTALL_BOOTLOADER` isn't `1` and no bootloader was installed previously.

`nixos-rebuild` apparently has a `--install-bootloader` flag that I never even knew existed. It is documented in the man page but nowhere else AFAICT.

This is a terrible UX.

### Expected behavior

For one, the script should fail gracefully rather than in a backtrace and give the user an obvious message which at least points them to the magic environment variable required to have the script try to install the bootloader.

IMO though, the bootloader should always either be clean-installed unless explicitly told not to.

Why are we bothering with `bootctl update` and all the complexity it entails?
I don't need any special version handling; if you i.e. roll back to a previous generation because the new one broke your bootloader for some reason, you wouldn't want the new bootloader to remain installed, you'd want the old one to be installed in again. This breaks the principle of least surprise and requires unnecessary complexity in the script.

### Additional context

GRUB always gets re-installed every time by default AFAIK and that's been working great for me.

### Notify maintainers

@Mic92 @jian-lin @winterqt @waldheinz

### Metadata

NixOS/nixpkgs@667e5581d16745bcda791300ae7e2d73f49fff25

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201677
