From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma: Keyboard does not work with Wayland
Date: Sat, 25 Mar 2023 14:13:54 +0000
Message-ID: <223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223074
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use a ThinkPad X250 with a broken internal keyboard via external USB keyboard.
Using Plasma 5 with Wayland instead of X11 results in loss of keyboard input.
Replugging the USB device does not help.
It does work with Wayland in other desktop environments, so I assume this is a bug in KDE's Plasma.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use
```
xserver = {
  displayManager = {
    defaultSession = "plasmawayland";
    sddm.enable = true;
  };
  desktopManager.plasma5.enable = true;
};
```
2. login
3. try to type

### Expected behavior
Keyboard input ought to work.

### Additional context
Keyboard works with
- Plasma/X11
- GNOME/Wayland
- Pantheon (not sure what's used there)

Pretty sure this used to work one or two releases ago, since I had to actively switch to X11 to unbreak my system.
Same breakages with unstable.

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.3333.83607dae4e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(kn): `"nixos"`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223074
