From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Fri, 31 Jul 2020 20:07:23 +0000
Message-ID: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`services.xserver.displayManager.startx.enable = true` creates a buggy X environment. The bottom cause seems to be that `nixpkgs.xorg.xinit` requires patching as upstream is not providing a well-maintained `startx` script. This affects all nix channels.

There 2 majors issues:

1. A user `dbus` is never spawned and the  environment variable `DBUS_SESSION_BUS_ADDRESS` is not set. Some programs relying on `dbus` fail. For example, when `gpg` asks for a password, `pinentry` has to fall back to a non X version.
1. A file with a magic cookie for `xauth` is never written.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable X: `services.xserver.enable = true`
1. Enable a window manager e.g.: `services.xserver.windowManager.stumpwm.enable = true`
1. Enable startx: `services.xserver.displayManager.startx.enable = true`
1. Write a minimal `~/.xinitrc` to execute your window manager
1. Reboot and run `startx`

**Expected behavior**
`startx` should behave similarly to the default `lightdm` display manager. In particular, programs relying on `dbus` should work fine.

**Additional context**
`startx` is not properly maintained by upstream. All [3 patches](https://github.com/archlinux/svntogit-packages/tree/packages/xorg-xinit/trunk) applied to Arch Linux `xorg-xinit` package seem necessary. Note Arch is one of the few distributions where `startx` is actively used and maintained.

Some of the patches applied by Arch remove code upstream developers do not know why [was added originally](https://gitlab.freedesktop.org/xorg/app/xinit/-/issues/9).

Furthermore, Nix has to make sure the script `share/factory/etc/X11/xinit/xinitrc.d/50-systemd-user.sh` in package `systemd` is sourced. This script is usually placed in `/etc/X11/xinit/xinitrc.d` by common distros and calls `dbus-update-activation-environment`.

**Notify maintainers**
@xeji @mlvzk @xaverdh 

**Metadata**
- system: `"x86_64-linux"`
- host os: `Linux 5.4.54, NixOS, 20.03.2676.38516a273cd (Markhor)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.6`
- channels(user): `""`
- channels(root): `"nixos-20.03.2676.38516a273cd, nixpkgs-18.09-darwin-18.09pre153253.7e88992a8c7"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xorg.xinit
# a list of nixos modules affected by the problem
module: services.xserver.displayManager.startx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94375
