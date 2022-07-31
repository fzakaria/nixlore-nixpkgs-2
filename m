From: "3nprob" <3nprob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-ng: 3.0.8 -> 3.1.0
Date: Sun, 31 Jul 2022 05:33:20 +0000
Message-ID: <165785.c1200352631@nixpkgs.nixlore.dev>
In-Reply-To: <165785@nixpkgs.nixlore.dev>
References: <165785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165785#issuecomment-1200352631
X-GitHub-Login: 3nprob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this on wayland (qtile, xdg-portal-wlr):
```
Warning: Couldn't get reply ((null):0, (null))
Warning: Error:  "No such interface “org.freedesktop.portal.ScreenCast” on object at path /org/freedesktop/portal/desktop" ((null):0, (null))
```

config:

```
services = {
  greetd = {
    enable = true;
    settings = rec {
      default_session = {
        command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --cmd '/home/user/.config/qtile/qtile-run.sh ${pkgs.qtile}/bin/qtile start -b wayland'";
        user = "user";
      };
    };
  };
  dbus = {
    enable = true;
    packages = with pkgs; [ upower dconf gnome2.GConf ];
  };
  xserver = {
    enable = false;
    desktopManager.gnome.enable = false;
    displayManager = {
      gdm = {
        enable = false;
        wayland = true;
      };
      defaultSession = "none+qtile";
    };
  }
  xdg = {
    portal = {
      wlr.enable = true;
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
      ];
      gtkUsePortal = true;
    };
  };
};

programs = {
  xwayland.enable = false;
};

users = {
  extraUsers.user = {
    extraGroups = [
      "wheel" "disk" "audio" "video"
    ];
    createHome = true;
    isNormalUser = true;
    uid = 1000;
    autoSubUidGidRange = true;
  };
};

environment = {
  gnome.excludePackages = (with pkgs; [
    evolutionWithPlugins
    gnome-connections
    gnome-photos
    gnome-tour
    orca
  ]) ++ (with pkgs.gnome; [
    baobab
    cheese
    eog
    epiphany
    geary
    gedit
    gnome-calculator
    gnome-calendar
    gnome-characters
    gnome-clocks
    gnome-contacts
    gnome-font-viewer
    gnome-logs
    gnome-maps
    gnome-music
    gnome-screenshot
    gnome-system-monitor
    gnome-terminal
    gnome-weather
    simple-scan
    totem
    yelp
  ]);
  systemPackages = (with pkgs;
    [
      vokoscreen-ng
      gnome.gnome-session
    ]);
};
```

`/home/user/.config/qtile/qtile-run.sh`

```
#!/bin/sh
export XDG_SESSION_TYPE=wayland
export XDG_SESSION_DESKTOP=qtile
export XDG_CURRENT_DESKTOP=qtile

export MOZ_ENABLE_WAYLAND=1
export CLUTTER_BACKEND=wayland
export QT_QPA_PLATFORM=wayland-egl
export ECORE_EVAS_ENGINE=wayland-egl
export ELM_ENGINE=wayland_egl
export SDL_VIDEODRIVER=wayland
export _JAVA_AWT_WM_NONREPARENTING=1
export NO_AT_BRIDGE=1

systemd-cat --identifier=qtile $@ -l DEBUG
```

not sure if it's something that falls under the scope of this pr or not.
