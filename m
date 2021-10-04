From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing cursor theme in GNOME
Date: Mon, 04 Oct 2021 17:50:00 +0000
Message-ID: <140505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
An ugly cursor is displayed that turns into a large white square on certain surfaces.

### Steps To Reproduce
Change config to the following:
```
services.xserver = {
  enable = true;
  displayManager.gdm.enable = true;
  desktopManager.gnome.enable = true;
};
```

### Expected behavior
A modern cursor theme that ships with GNOME by default is applied.

### Additional context
The journal displays `gnome-shell-wr[2198]: No cursor theme available, please install a cursor theme`

The directory `/run/current-system/sw/share/icons/Adwaita/cursors/` exists and is filled.

### Notify maintainers
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.19, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre320334.82155ff501c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - gnome.gnome-shell
# a list of nixos modules affected by the problem
module:
 - services/x11/desktop-managers/gnome.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140505
