From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome: make it possible to remove core packages
Date: Mon, 30 May 2022 01:49:50 +0000
Message-ID: <151005.rc884364689@nixpkgs.nixlore.dev>
In-Reply-To: <151005.patch.42ceb20d291c@nixpkgs.nixlore.dev>
References: <151005@nixpkgs.nixlore.dev> <151005.patch.42ceb20d291c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151005#discussion_r884364689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -400,6 +403,18 @@ in
> [...]
> +        ]
> +        ++ (
> +          utils.removePackagesByName
> +            [
> +              pkgs.gnome.gnome-shell-extensions
> +            ]
> +            config.environment.gnome.excludePackages
> +        );

```suggestion
      services.xserver.desktopManager.gnome.sessionPath = [
        pkgs.gnome.gnome-shell
      ] ++ (utils.removePackagesByName [
        pkgs.gnome.gnome-shell-extensions
      ] config.environment.gnome.excludePackages);
```
