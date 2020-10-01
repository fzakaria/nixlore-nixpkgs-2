From: "jerbaroo" <jerbaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set displayManager wallpaper same as plymouth
Date: Thu, 01 Oct 2020 13:14:14 +0000
Message-ID: <99273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99273
X-GitHub-Login: jerbaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently the Plymouth splashscreen accepts a path to a logo for styling. While the lightdm accepts a path for a background wallpaper. This makes it very difficult to have a stable background image during the startup sequence.

The goal is to have a stable background image during startup. Part of the problem is that plymouth does not start early enough (not this issue, see comments [here](https://discourse.nixos.org/t/how-can-i-set-up-silent-boot/4550/7)), and the second part of the problem is that the default display manager does allow for setting a wallpaper the same as Plymouth (this issue).

**To Reproduce**
Steps to reproduce the behavior:
1. set `boot.plymouth.enable = true;`
2. set `services.xserver.displayManager.lightdm.enable = true;` 
3. load configuration and reboot

**Expected behavior**
a wallpaper that does not flicker or change until the password prompt is show.

**Additional context**
I could not find an issue related to starting Plymouth in stage 1 instead of stage 2 see comments [here](https://discourse.nixos.org/t/how-can-i-set-up-silent-boot/4550/7). Perhaps an issue should also be created for that.

**Notify maintainers**
@ElvishJerricco 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 20.03.3087.b4db68ff563 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(jeremy): `""`
 - channels(root): `"nixos-20.03.3087.b4db68ff563, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99273
