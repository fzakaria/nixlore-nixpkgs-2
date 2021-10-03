From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-tweaks: "Suspend when lid closed" option leaks store path in home directory
Date: Sun, 03 Oct 2021 00:44:11 +0000
Message-ID: <140336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140336
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In gnome-tweaks, turning off the setting "suspend when lid closed" creates `.config/autostart/ignore-lid-switch-tweak.desktop` in the user's home directory. It contains a line like `Exec=/nix/store/w8d59rp9m48qszws71zhs4i59lmhk4pa-gnome-tweaks-40.0/libexec/gnome-tweak-tool-lid-inhibitor`, which means that it will stop working when that store path goes out of date and gets garbage collected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In gnome-tweaks, turn off "Suspend when lid closed"
2. Look in `~/.config/autostart/ignore-lid-switch-tweak.desktop` and see the store path

### Expected behavior
The .desktop file should not directly use the store path.

### Additional context
First mentioned in #136066.

### Notify maintainers
@hedning @jtojnar @maxeaubrey

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.68, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre319562.c21ba4f7bb4, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140336
