From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Long wifi interface name crashes wpa_supplicant
Date: Tue, 11 Jan 2022 17:40:03 +0000
Message-ID: <154616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154616
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A long wifi interface name (in my case `wlp0s20f3`) causes wpa_supplicant to crash. This is due to a bug in wpa_supplicant that has since been fixed ([commit](https://w1.fi/cgit/hostap/commit/?id=c0b88d1)), but the fix has not yet been released (version 2.9 does not contain the fix, as seen [here](https://w1.fi/cgit/hostap/tree/wpa_supplicant/p2p_supplicant.c?h=hostap_2_9&id=ca8c2bd28ad53f431d6ee60ef754e98cfdb4c17b#n3803)).

The fix is small and I think adding it to the [patches in the wpa_supplicant nix expression](https://github.com/NixOS/nixpkgs/blob/bf5ccaa482c4dddbb9ecacfdd34d0c179c510a14/pkgs/os-specific/linux/wpa_supplicant/default.nix#L20) would address this issue.

I encountered this when trying to connect to wifi during a NixOS install from the minimal ISO. The workarounds I found were to either use a wired connection or use a different ISO that provided NetworkManager.

### Steps To Reproduce
There's probably an easier way to repro, but these are the steps that I used to reproduce the behavior:
1. Get a machine whose wifi interface has a sufficiently long name, such as `wlp0s20f3`.
2. Create a bootable USB from the minimal ISO: https://channels.nixos.org/nixos-21.11/latest-nixos-minimal-x86_64-linux.iso
3. Follow directions for [Networking in the installer](https://nixos.org/manual/nixos/stable/index.html#sec-installation-booting-networking), specifically those for the minimal installer,
    > To configure the wifi, first start `wpa_supplicant` with `sudo systemctl start wpa_supplicant`, then run `wpa_cli` ...
4. The messages from `wpa_cli` will make it appear to have worked, however, subsequently testing connectivity will prove otherwise, and checking logs (`journalctl -f -u wpa_supplicant`) will reveal failure.

### Expected behavior
wpa_supplicant provides a working wifi connection.

### Additional context
Looking for the root cause led me to a [similar report](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=976091), requesting that the fix be included in wpa_supplicant on Debian, and a [discussion on GitLab](https://gitlab.gnome.org/GNOME/gnome-network-displays/-/issues/70) that explained the issue.
> tl;dr If you have an interface name that is quite long (in my case wlp0s20f2), adding the "p2p-dev-" will make it bigger than the allowed length of 15, which causes wpa_supplicant to segfault.

### Notify maintainers
@MarcWeber @Ma27 

### Metadata
The result of running `nix-shell -p nix-info --run "nix-info -m"` from a bootable USB with the minimal ISO (https://channels.nixos.org/nixos-21.11/latest-nixos-minimal-x86_64-linux.iso):

```console
[nixos@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.10.90, NixOS, 21.11 (Porcupine)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.16`
- channels(root): `"nixos-21.11.335130.386234e2a61"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154616
