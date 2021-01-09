From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ugly font rendering in GTK apps when using xdg-desktop-portal
Date: Sat, 09 Jan 2021 13:36:03 +0000
Message-ID: <108855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108855
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After enabling xdg-desktop-portal, GTK apps don't have font anti-aliasing and it looks quite unbearable.

**To Reproduce**
Steps to reproduce the behavior:
1. build a vm with the following config:
```
{ pkgs, ... }:

{
  users.users.pbb = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };
  security.sudo.wheelNeedsPassword = false;
  services.getty.autologinUser = "pbb";
  programs.sway.enable = true;
  systemd.user.services.xdg-desktop-portal.wantedBy = [ "default.target" ];
  systemd.user.services.xdg-desktop-portal-wlr.wantedBy = [ "default.target" ];
  xdg.portal.enable = true;
  xdg.portal.gtkUsePortal = true;
  xdg.portal.extraPortals = with pkgs; [ xdg-desktop-portal-wlr ];
  environment.variables.GTK_USE_PORTAL = "1";
  environment.variables.GDK_BACKEND = "wayland";
  environment.systemPackages = with pkgs; [
    termite
    dino
    wofi
  ];
  programs.bash.loginShellInit = ''
    if [ "$(tty)" == "/dev/tty1" ]; then
      exec sway
    fi
  '';
}
```

2. Start a GTK application (Super+Enter for terminal -> dino)
3. Observe the ugly font

**Expected behavior**
Fonts should look the same as before / good.

**Screenshots**
![screenshot](https://user-images.githubusercontent.com/3250809/104092899-4c5a9700-5287-11eb-94e8-5cfb2450ea63.png)


**Additional context**
I need the xdg-desktop-portal for desktop recording.

**Notify maintainers**
@jtojnar  @minijackson @worldofpeace 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- xdg-desktop-portal
- gtk3
# a list of nixos modules affected by the problem
module:
- xdg.portal
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108855
