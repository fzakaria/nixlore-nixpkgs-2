From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Sun, 31 Jan 2021 19:52:35 +0000
Message-ID: <100057.rc567474987@nixpkgs.nixlore.dev>
In-Reply-To: <100057.rc567437757@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.rc567437757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r567474987
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -184,15 +183,19 @@ in
> [...]
> -      };
> +      # Seed our configuration into nixos-generate-config
> +      system.nixos-generate-config.desktopConfiguration = ''
> +        # Enable the Plasma 5 Desktop Environment.
> +        services.xserver.enable = true;
> +        services.xserver.displayManager.sddm.enable = true;
> +        services.xserver.desktopManager.plasma5.enable = true;
> +      '';

What? It seems we've pushed removing this and my pull request added this. Without this there the generated config for the plasma5 iso won't have this configuration anymore. Please re add @pasqui23 ?
