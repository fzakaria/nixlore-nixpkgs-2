From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emojis do not render in `pango` based apps (Gtk, etc).
Date: Thu, 08 Jun 2023 14:26:56 +0000
Message-ID: <236671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236671
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am going mad trying to get emojis to work. They render fine in Firefox and apps like Telegram. They also work in `st` (the terminal emulator). 

However, they do not work in apps like `gedit`, `gnome-terminal`, `rofimoji`, `emotone`, etc. I think this is a `pango` issue because when I run:
```
pango-view --font="Noto Color Emoji" ...
```
And pass strings or files with emojies they do not render properly, even though I've applied all `fontconfig` tweaks I could get my hold of on the internet.

### Steps To Reproduce
```
pango-view --font="Noto Color Emoji" ...
```

### Expected behavior

You see emojis.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.553.e7603eba51f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-18.03-18.03, nixos-18.09-18.09, nixos-19.03-19.03, nixos-19.09-19.09, nixos-20.03-20.03, nixos-20.09-20.09, nixos-21.11-21.11, nixos-22.05-22.05, nixos-22.11-22.11, nixos-23.05-23.05, nixos-unstable"`
 - channels(raskolnikov): `"nixgl, nixpkgs"`
 - nixpkgs: `/home/raskolnikov/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236671
