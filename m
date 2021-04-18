From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen sharing in Firefox with Wayland Gnome
Date: Sun, 18 Apr 2021 17:07:19 +0000
Message-ID: <119810.c822024970@nixpkgs.nixlore.dev>
In-Reply-To: <119810@nixpkgs.nixlore.dev>
References: <119810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119810#issuecomment-822024970
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for getting back to me. I am on version 87.0 too. That's the one with the issue. In version 85.0.1 it works for me. Sorry, it wasn't clear in my original message. I edited it.

Previously I didn't have any XDG Portal specific configuration and it was working. After the problem began I tried setting up xdg portal as described in <https://nixos.wiki/wiki/Firefox> and now I have the following lines in my `/etc/nixos/configuration.nix`:
```nix
{ config, pkgs, ... }:

{ 
# ...

  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.wayland = true;
  services.xserver.displayManager.gdm.enable = true;
  services.pipewire.enable = true;

  ## This is from https://nixos.wiki/wiki/Firefox
  ## Trying to get https://discourse.nixos.org/t/screen-sharing-with-wayland-gnome/12449
  ## Makes Gnome Shell startup very slow (> 60s) and doesn't fix the sharing problem
  # xdg = {
  #   portal = {
  #     enable = true;
  #     extraPortals = with pkgs; [
  #       xdg-desktop-portal-wlr
  #       xdg-desktop-portal-gtk
  #     ];
  #     gtkUsePortal = true;
  #   };
  # };

# ...
}
```
As you see I've tried to explicitly setup XDG portal (the commented out lines) but it didn't help.

Here are relevant parts of `~/.config/nixpkgs/home.nix`:
``` nix
{ config, pkgs, ... }:

{ 
# ...

  systemd.user.sessionVariables = {
    # firefox screencapture
    MOZ_ENABLE_WAYLAND="1";
    MOZ_USE_XINPUT2="1";

    # SDL
    SDL_VIDEODRIVER="wayland";

    # QT
    QT_QPA_PLATFORM="wayland";
  };

  programs.firefox = {
    enable = true;
    package = pkgs.wrapfirefox pkgs.firefox-unwrapped {
      forcewayland = true;
      extrapolicies = {
        extensionsettings = {};
      };
    };
  };
  ## Previously was:
  # programs.firefox.enable = true;

# ...
}
