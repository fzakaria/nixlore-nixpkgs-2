From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implement GRUB_SAVEDEFAULT and GRUB_DEFAULT=saved options
Date: Sat, 02 Jan 2021 09:55:32 +0000
Message-ID: <108206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108206
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Not 100% sure this counts as a bug because really it's a feature disparity with upstream GRUB. The issue is it is not possible to easily cause grub to reboot into the same selected menuentry as last time.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Nix using `boot.loader.grub.enable = true`
2. Look for where to add `GRUB_SAVEDEFAULT=true` and `GRUB_DEFAULT=saved` or an equivalent nix option

**Expected behavior**
Adding `GRUB_SAVEDEFAULT=true` and `GRUB_DEFAULT=saved` to `boot.loader.grub.extraConfig` would add these to a config in `/etc/grub.d/00_custom` or somesuch and then `grub-mkconfig` would be used at install time to generate a `grub.cfg` with savedefault behaviour.

**Additional context**
[More discussion of the problem on Reddit.](https://www.reddit.com/r/NixOS/comments/klahwf/how_do_i_make_grub_remember_the_last_accessed/), another user and I both want this feature, I tried to implement it using the options available.

Possible solutions I see are adding an option to implement this behaviour in `nixos/modules/system/boot/loader/grub/install-grub.pl` directly, thus duplicating the work of upstream grub maintainers, or to rewrite that to use `grub-mkconfig` and probably cause massively breaking changes to the grub options. 

**Notify maintainers**
@edolstra 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.85, NixOS, 20.09.2405.e065200fc90 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2405.e065200fc90"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108206
