From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Mon, 01 Feb 2021 14:19:19 +0000
Message-ID: <100057.rc567858821@nixpkgs.nixlore.dev>
In-Reply-To: <100057.rc567437757@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.rc567437757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r567858821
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

@worldofpeace This PR is based on a Nixpkgs commit from October, before you implemented `system.nixos-generate-config.desktopConfiguration` in November, and hasn't been rebased since. This part of your commit was `git add`ed in this  unrelated PR by mistake.
