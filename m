From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `swapDevices` doesn't create a proper swapfile on btrfs
Date: Wed, 26 Jan 2022 10:27:13 +0000
Message-ID: <156829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156829
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `swapDevices` to create and activate a swapfile on btrfs, it fails with messages like this:
```
A dependency job for swap.target failed. See 'journalctl -xe' for details.
warning: the following units failed: swapfile.swap

× swapfile.swap - /swapfile
     Loaded: loaded (/etc/fstab; generated)
     Active: failed (Result: exit-code) since Wed 2022-01-26 18:15:02 CST; 23ms ago
       What: /swapfile
       Docs: man:fstab(5)
             man:systemd-fstab-generator(8)
         IP: 0B in, 0B out
        CPU: 2ms

Jan 26 18:15:02 toy systemd[1]: Activating swap /swapfile...
Jan 26 18:15:02 toy swapon[125673]: swapon: /swapfile: swapon failed: Invalid argument
Jan 26 18:15:02 toy systemd[1]: swapfile.swap: Swap process exited, code=exited, status=255/EXCEPTION
Jan 26 18:15:02 toy systemd[1]: swapfile.swap: Failed with result 'exit-code'.
Jan 26 18:15:02 toy systemd[1]: Failed to activate swap /swapfile.
warning: error(s) occurred while switching to the new configuration
```
The kernel says:
```
Jan 26 18:15:02 toy kernel: BTRFS warning (device nvme0n1p2): swapfile must not be copy-on-write
```
I am not very familiar with Nix, but after reading the corresponding [swap.nix](https://github.com/NixOS/nixpkgs/blob/17c61e97723ef2b10b60fd497b0e4eebe3b8655c/nixos/modules/config/swap.nix) and [btrfs manual](https://btrfs.readthedocs.io/en/latest/Swapfile.html), it seems that creating a swapfile on btrfs requires disabling copy-on-write for that file (via `chattr +C swapfile`) as well. However, `swap.nix` doesn't do it currently.

BTW, manually creating the swapfile and letting NixOS activating it works fine for me.

### Steps To Reproduce

1. Add `swapDevices = [{ device = "/swapfile"; size = 1024; }];` to `hardware-configuration.nix` (`/` is supposed to be mounted as btrfs).
2. Run `sudo nixos-rebuild switch`.

### Expected behavior

Swapfile is created and activated without any issue.

### Additional context

There is a workaround on NixOS Discourse: <https://discourse.nixos.org/t/how-do-i-set-up-a-swap-file/8323/7>.

### Notify maintainers

@Artturin

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 5.15.11-zen1, NixOS, 22.05 (Quokka)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.5.1`
- channels(root): `"nixos-22.05pre348581.c07b471b52b, home-manager"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156829
