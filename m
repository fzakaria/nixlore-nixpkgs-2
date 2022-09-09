From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Fri, 09 Sep 2022 12:36:19 +0000
Message-ID: <190314.c1241924823@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-1241924823
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is XWayland enabled there?
> 
> AFAIK PacketTracer doesn't work natively with Wayland

Xwayland is enabled, I'm not sure how to check if it actually uses it.

Here is an excerpt from my configuration regarding the graphical envs:

```
  xdg = {
    autostart.enable = true;
    portal = {
      enable = true;
      wlr = {
        enable = true;
      };
      gtkUsePortal = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
      ];
    };
  };



  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraPackages = with pkgs; [
      wl-clipboard
      dmenu
      alacritty
      swaylock
      waybar
      flameshot
      wdisplays
    ];
    extraSessionCommands = ''
      export MOZ_ENABLE_WAYLAND=1
      export MOZ_USE_XINPUT2=1
      export XDG_SESSION_TYPE=wayland
      export XDG_CURRENT_DESKTOP=sway
      export SDL_VIDEODRIVER=wayland
      export _JAVA_AWT_WM_NONREPARENTING=1
      export QT_QPA_PLATFORM=wayland
      export XDG_SESSION_DESKTOP=sway
    '';
  };

  programs.xwayland.enable = true;
```
