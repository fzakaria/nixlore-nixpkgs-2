From: "nurelin" <nurelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package the (Pop!_OS) COSMIC Desktop Environment
Date: Sun, 28 Aug 2022 12:24:12 +0000
Message-ID: <144411.c1229446253@nixpkgs.nixlore.dev>
In-Reply-To: <144411@nixpkgs.nixlore.dev>
References: <144411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144411#issuecomment-1229446253
X-GitHub-Login: nurelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I have updated [the PR on my own branch](https://github.com/nurelin/nixpkgs/tree/nurelin/cosmic).

Everything mostly works except for the dock.

Sadly, I will not push further [because this DE has the same problem as GNOME
with regards to workspaces and multiple screens](https://github.com/pop-os/shell/issues/823).

If anyone wants to try it, I used this configuration:
```nix
  # nixos conf
  
  environment.systemPackages = with pkgs; [
      pop-desktop-widget
      pop-control-center
      pop-launcher
      pop-shell-shortcuts
    ];

  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    displayManager.gdm.wayland = true;
    desktopManager.gnome.enable = true;
  };
  
  gnome.core-utilities.enable = true;
```
```nix
  # HomeManager conf

  home.packages = with pkgs; [
    gnome.nautilus
    gnome.gnome-shell-extensions
    gnomeExtensions.appindicator
    gnomeExtensions.pop-shell
    gnomeExtensions.cosmic-dock
    gnomeExtensions.cosmic-workspaces
    gnomeExtensions.pop-cosmic
  ];


    dconf = {
    enable = true;
    settings = {
      "org/gnome/shell" = {
        disable-user-extensions = false;
        enabled-extensions = [
          # cosmic-dock needs dash-to-dock
          "dash-to-dock@micxgx.gmail.com"
          #"cosmic-dock@system76.com"

          "native-window-placement@gnome-shell-extensions.gcampax.github.com"

          #"user-theme@gnome-shell-extensions.gcampax.github.com"
          #"workspace-indicator@gnome-shell-extensions.gcampax.github.com"
          "appindicatorsupport@rgcjonas.gmail.com"
          "pop-shell@system76.com"
          "cosmic-workspaces@system76.com"
          "pop-cosmic@system76.com"
        ];
      };

      # disable incompatible shortcuts
      "org/gnome/mutter/wayland/keybindings" = {
        # restore the keyboard shortcuts: disable <super>escape
        restore-shortcuts = [];
      };
      "org/gnome/desktop/wm/keybindings" = {
        # hide window: disable <super>h
        minimize = [ "<super>comma" ];
        # switch to workspace left: disable <super>left
        switch-to-workspace-left = [];
        # switch to workspace right: disable <super>right
        switch-to-workspace-right = [];
        # maximize window: disable <super>up
        maximize = [];
        # restore window: disable <super>down
        unmaximize = [];
        # move to monitor up: disable <super><shift>up
        move-to-monitor-up = [];
        # move to monitor down: disable <super><shift>down
        move-to-monitor-down = [];
        # super + direction keys, move window left and right monitors, or up and down workspaces
        # move window one monitor to the left
        move-to-monitor-left = [];
        # move window one workspace down
        move-to-workspace-down = [];
        # move window one workspace up
        move-to-workspace-up = [];
        # move window one monitor to the right
        move-to-monitor-right = [];
        # super + ctrl + direction keys, change workspaces, move focus between monitors
        # move to workspace below
        switch-to-workspace-down = [ "<primary><super>down" "<primary><super>j" ];
        # move to workspace above
        switch-to-workspace-up = [ "<primary><super>up" "<primary><super>k" ];
        # toggle maximization state
        toggle-maximized = [ "<super>m" ];
        # close window
        close = [ "<super>q" "<alt>f4" ];
      };
      "org/gnome/shell/keybindings" = {
        open-application-menu = [];
        # toggle message tray: disable <super>m
        toggle-message-tray = [ "<super>v" ];
        # show the activities overview: disable <super>s
        toggle-overview = [];
      };
      "org/gnome/mutter/keybindings" = {
        # disable tiling to left / right of screen
        toggle-tiled-left = [];
        toggle-tiled-right = [];
      };
      "org/gnome/settings-daemon/plugins/media-keys" = {
        # lock screen
        screensaver = [ "<super>escape" ];
        # home folder
        home = [ "<super>f" ];
        # launch email client
        email = [ "<super>e" ];
        # launch web browser
        www = [ "<super>b" ];
        # launch terminal
        terminal = [ "<super>t" ];
        # rotate video lock
        rotate-video-lock-static = [];
      };
      "org/gnome/mutter" = {
        workspaces-only-on-primary = false;
      };
    };
  };
```
