From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Tue, 13 Jul 2021 20:03:40 +0000
Message-ID: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using [mirroredBoots](https://search.nixos.org/options?channel=21.05&show=boot.loader.grub.mirroredBoots&query=mirroredBoots) with / on tmpfs, the following error occurs when building or rebuilding nixos:
````
...
evaluating file '/nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/tools/misc/grub/2.0x.nix'
evaluating file '/nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/development/tools/gnulib/default.nix'
updating GRUB 2 menu...
updating GRUB 2 menu...
updating GRUB 2 menu...
Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/nvycxmg4g2q5jyqdxfvkgi95sqs48iw3-install-grub.pl line 202.
warning: error(s) occurred while switching to the new configuration
````

The build stops there.  However, the build is actually completed and Grub updated, so I can reboot into the new derivation.

This doesn't occur with a normal / on tmpfs installation, only / on tmpfs using mirroredBoots.

**To Reproduce**
Steps to reproduce the behavior:
1. Configure `hardware-configuration.nix` with [/ on tmpfs](https://elis.nu/blog/2020/05/nixos-tmpfs-as-root/).
2. Configure `configuration.nix` and `hardware-configuration.nix` for mirroredBoots with two EFI boot partitions on different drives [[1]](https://elis.nu/blog/2019/08/encrypted-zfs-mirror-with-mirrored-boot-on-nixos/), [[2]](https://discourse.nixos.org/t/nixos-on-mirrored-ssd-boot-swap-native-encrypted-zfs/9215/5)
3. `nix-build` or `nix-rebuild` (dry-build and dry-activate succeed with no error, only boot/switch/etc cause this error)

**Expected behavior**
Re/Build should complete as normal.

**Additional context**

It seems the problem is that `blkid /` returns nothing when / is on tmpfs.  Can verify this by calling blkid on the commandline.  However, this error does not occur on a normal, single-boot-partition / on tmpfs configuration, only when using mirroredBoots simultaneously with / on tmpfs.

`configuration.nix` (boot properties subset) and `hardware-configuration.nix` in this gist:  https://gist.github.com/byrongibson/ff2a6befdf53b94d9ea50fc8441fd35d

Full `configuration.nix` here:  https://github.com/byrongibson/nixos-setup/blob/main/config/configuration.tmpfsroot.zfscrypt.full.z11pa-d8.nix

**Notify maintainers**

@domenkozar
@teto
@xaverdh

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1408.9376bf7b342 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130125
