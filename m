From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nwg-launchers: no icons shown
Date: Thu, 30 Dec 2021 17:46:45 +0000
Message-ID: <152761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152761
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce

Window Manager: `sway`

`configuration.nix`:
```
  [...]
  programs.sway.enable = true;
  programs.sway.extraPackages = with pkgs; [
    [...]
    gnome3.adwaita-icon-theme
    nwg-launchers
  ];
  programs.sway.wrapperFeatures.gtk = true;
```

### Expected behavior
Show icons.

### Screenshots
![20211230_18h37m57s_grim](https://user-images.githubusercontent.com/1482768/147775400-69ea4e38-41a1-45ee-8c2a-31f8bb7adca6.png)

### Notify maintainers
@bbigras @Artturin 

### Metadata
```console
 asbachb@nixos-t14s  ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(asbachb): `""`
 - channels(root): `"nixos-22.05pre341453.ac169ec6371, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

### Additional context
```console
asbachb@nixos-t14s  ~  nwggrid
INFO: wm: sway
INFO: Locale: en
INFO: Using css file '"/home/asbachb/.config/nwg-launchers/nwggrid/style.css"'
ERROR: Failed to load icon 'vlc': Icon 'vlc' not present in theme Adwaita
ERROR: Failed to load icon 'vlc': Failed to open file “/usr/share/pixmaps/vlc”: No such file or directory
falling back to placeholder
ERROR: Failed to load icon 'org.gnome.Evince': Icon 'org.gnome.Evince' not present in theme Adwaita
ERROR: Failed to load icon 'org.gnome.Evince': Failed to open file “/usr/share/pixmaps/org.gnome.Evince”: No such file or directory
falling back to placeholder
ERROR: Failed to load icon 'firefox': Icon 'firefox' not present in theme Adwaita
ERROR: Failed to load icon 'firefox': Failed to open file “/usr/share/pixmaps/firefox”: No such file or directory
falling back to placeholder
ERROR: Failed to load icon 'gparted': Icon 'gparted' not present in theme Adwaita
ERROR: Failed to load icon 'gparted': Failed to open file “/usr/share/pixmaps/gparted”: No such file or directory
```

Icon Loading in nwg_launcher: https://github.com/nwg-piotr/nwg-launchers/blob/4dde40e2a0d82ae87a262e0c2babd22e309d28bf/common/nwg_classes.cc#L243-L263

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152761
