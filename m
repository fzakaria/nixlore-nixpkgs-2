From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Evolution ews: wrap evolution and evolution data server, fix nixos module.
Date: Mon, 09 Nov 2020 02:08:56 +0000
Message-ID: <103135.rc519517503@nixpkgs.nixlore.dev>
In-Reply-To: <103135.patch.f45f22d51901@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev> <103135.patch.f45f22d51901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135#discussion_r519517503
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/evolution-data-server.nix b/nixos/modules/services/desktops/gnome3/evolution-data-server.nix
> @@ -14,32 +14,54 @@ with lib;
> [...]
> +
> +        services.dbus.packages = [ bundle ];
> +
> +        systemd.packages = [ bundle ];
> +      })
> +      (mkIf config.services.gnome3.evolution.enableGui {
> +        services.gnome3.evolution.enableDataServer = true;
> +      })

I'm not sure I really like these option names from a user pov, I feel like this would make more sense
```
programs.evolution.enable
services.gnome3.evolution-data-server.enable
```
