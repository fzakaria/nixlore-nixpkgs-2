From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome: make it possible to remove core packages
Date: Mon, 30 May 2022 01:51:00 +0000
Message-ID: <151005.rc884365013@nixpkgs.nixlore.dev>
In-Reply-To: <151005.patch.42ceb20d291c@nixpkgs.nixlore.dev>
References: <151005@nixpkgs.nixlore.dev> <151005.patch.42ceb20d291c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151005#discussion_r884365013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -452,26 +467,32 @@ in
> [...]
> +              pkgs.orca
> +              pkgs.glib # for gsettings program
> +              pkgs.gnome-menus
> +              pkgs.gtk3.out # for gtk-launch program
> +              pkgs.xdg-user-dirs # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
> +            ]
> +            config.environment.gnome.excludePackages
> +        );

```suggestion
      environment.systemPackages = with pkgs.gnome; [
        gnome-shell
      ] ++ (utils.removePackagesByName [
        adwaita-icon-theme
        nixos-background-info
        gnome-backgrounds
        gnome-bluetooth
        gnome-color-manager
        gnome-control-center
        gnome-shell-extensions
        gnome-themes-extra
        pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
        pkgs.gnome-user-docs
        pkgs.orca
        pkgs.glib # for gsettings program
        pkgs.gnome-menus
        pkgs.gtk3.out # for gtk-launch program
        pkgs.xdg-user-dirs # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
      ] config.environment.gnome.excludePackages);
```
