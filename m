From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Sun, 31 Jan 2021 14:56:32 +0000
Message-ID: <100057.rc567437757@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r567437757
X-GitHub-Login: roedals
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

I believe this shouldn't be here (this is handled by 99d511124620cad08e1bac2c0ca29ea3222d7f5d, see [here](https://github.com/NixOS/nixpkgs/commit/99d511124620cad08e1bac2c0ca29ea3222d7f5d#diff-03fbf9f534327a96ff2a6a1b6b3aa40a397d3dd9cac950f5af0ed500316b7512)).
