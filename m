From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect theme.txt location when setting GRUB theme
Date: Wed, 24 May 2023 19:20:48 +0000
Message-ID: <233865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233865
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After setting `boot.loader.grub.theme`, the `theme` variable in grub.cfg is set to `($drive1)//theme/theme.txt` instead of something like `($drive1)//grub/themes/[theme_dir]/theme.txt`, where [theme_dir] is the theme's directory.

This makes the GRUB theme show the default NixOS GRUB background with an error saying `'//theme/theme.txt' not found`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install GRUB 2 on NixOS
2. Set `boot.loader.grub.theme` to a GRUB theme other than the default (e.g. `pkgs.libsForQt5.breeze-grub`)
3. Viewing /boot/grub/grub.cfg should show the incorrect theme setting.
4. Rebooting should show the aforementioned error before booting normally, albeit without the intended GRUB theme. Note that the error may overlap with the NixOS logo on the background image and be difficult to read.

### Expected behavior
I expected the GRUB theme to display properly.

### Screenshots
Below is a screenshot of the error. Note that the error text is the same color as the NixOS logo and overlaps with it.
![Screenshot_nixos-unstable_grub_error](https://github.com/NixOS/nixpkgs/assets/29845794/3e1b110c-03ff-4a3b-a970-9cb1ef51f3fb)

### Additional context
My NixOS config uses flakes. This error was experienced on a QEMU virtual machine using UEFI.

### Notify maintainers
It looks like this line in install-grub.pl might be to blame, although I am not very familiar with NixOS's internals: https://github.com/NixOS/nixpkgs/blame/1eae9f8f1b6a444b15d9037d4b8f2ca7da045a3f/nixos/modules/system/boot/loader/grub/install-grub.pl#L388

@ajs124 appears to be the last person to touch this line two weeks ago, but it looks like it was already there and they just indented it.

 I apologize in advance if I @'d the wrong person.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.05 (Stoat), 23.05.20230520.3005f20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233865
