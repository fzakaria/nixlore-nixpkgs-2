From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Wed, 26 Apr 2023 10:21:55 +0000
Message-ID: <162562.c1523177264@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1523177264
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Workaround:**

The solution was a combination of multiple steps:
1. Disable MangoHud if used globally: `programs.mangohud.enableSessionWide = false;` _(Alternatively it sounds like it's possible to bypass the segmentation fault with `ENABLE_VKBASALT=1` https://github.com/flightlessmango/MangoHud/issues/822)_

2. Don't force Wayland since GameScope still uses XWayland. The biggest culprit seems to be `SDL_VIDEODRIVER`, leaving it unset might be the best idea. Here's my envs on Hyprland:
```nix
{
  wayland.windowManager.hyprland.xwayland.enable = true;

  home-manager.users.me.home.sessionVariables = {
    GDK_BACKEND = "wayland,x11";
    QT_QPA_PLATFORM = "wayland;xcb";
    #SDL_VIDEODRIVER = "x11";
    CLUTTER_BACKEND = "wayland";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Hyprland";
    WLR_NO_HARDWARE_CURSORS = "1";
  };
}
```

4. Fix undefined symbols in X11 session (Thanks @BillHuang2001):
```nix
{
  environment.systemPackages = with pkgs; [ gamescope ];
  nixpkgs.config.packageOverrides = pkgs: {
    steam = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [
        xorg.libXcursor
        xorg.libXi
        xorg.libXinerama
        xorg.libXScrnSaver
        libpng
        libpulseaudio
        libvorbis
        stdenv.cc.cc.lib
        libkrb5
        keyutils
      ];
    };
  };
}
```

5. I was able to use GameScope with GameMode and MangoHud like this with my 3840x1600@120 display in Steam. Goto Steam > Game > Properties > Launch Options and add:
```
gamescope -W 3840 -H 1600 -r 119 -f -e -- mangohud gamemoderun %command%
```

Some minor issues that I've encountered with GameScope:
* GameScope breaks my keyboard layout (maybe because I don't use `services.xserver.layout`?).
* The game (sometimes) continues to run in the background after closing it from Steam.
* Seems like fonts are rendered slightly differently (meaning more sharp while they're  smooth/antialiased outside GameScope, perhaps this is relevant: https://nixos.wiki/wiki/Sway#Missing_fonts_on_Xorg_applications).

I benchmarked GameScope versus running directly in Wayland with my configuration and I found the Wayland session to be noticeably smoother. Frametimes and FPS were slightly better in Hyprland/Wayland according to MangoHud with Xanmod 6.2 kernel and performance governor. I also found that GameScope performs a lot better when VRR is enabled and direct scanout is disabled: `--adaptive-sync --force-composition`.

Hope this helps anyone!
