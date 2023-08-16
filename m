From: "sacsbrainz" <sacsbrainz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: failed to create symbolic link '/nix/store/2qywk18bv432ca2znk21964hbm1xkl41-user-units/xdg-desktop-portal-hyprland.service': File exists
Date: Wed, 16 Aug 2023 23:17:42 +0000
Message-ID: <249645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249645
X-GitHub-Login: sacsbrainz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
this was my fomer nixos config before i was told i did it wrongly

```
...
  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };
...

  home-manager.users.sacs = {pkgs, ...}: {
    home.username = "sacs";
    home.homeDirectory = "/home/sacs";
    fonts.fontconfig.enable = true;
    home.packages = with pkgs; [
      ...
      xdg-desktop-portal-hyprland
  ];
....
```
but now i corrected it to this

```
...
  services = {
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };
...
  xdg = {
    portal = {
      enable = true;
      extraPortals = with pkgs; [
       xdg-desktop-portal-hyprland
      ];
    };
 };
```

when i run
`sudo nixos-rebuild switch`

i get this error


```
these 4 derivations will be built:
  /nix/store/0kw6sk6x7mrhq4p0pac6l80vijmxbff1-user-units.drv
  /nix/store/apwvimnnphh38d2xp47s05bm2i2gsk0v-system-units.drv
  /nix/store/561lg1xs9klpz6h0qrpp860h54b5qrgb-etc.drv
  /nix/store/2lql1yw4r9fwpmlflvd3f0kff8wwhzaz-nixos-system-nixos-23.11pre509514.9e1960bc196b.drv
building '/nix/store/apwvimnnphh38d2xp47s05bm2i2gsk0v-system-units.drv'...
building '/nix/store/0kw6sk6x7mrhq4p0pac6l80vijmxbff1-user-units.drv'...
ln: failed to create symbolic link '/nix/store/2qywk18bv432ca2znk21964hbm1xkl41-user-units/xdg-desktop-portal-hyprland.service': File exists
error: builder for '/nix/store/0kw6sk6x7mrhq4p0pac6l80vijmxbff1-user-units.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/561lg1xs9klpz6h0qrpp860h54b5qrgb-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2lql1yw4r9fwpmlflvd3f0kff8wwhzaz-nixos-system-nixos-23.11pre509514.9e1960bc196b.drv' failed to build
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[sacs@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11pre509514.9e1960bc196b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249645
