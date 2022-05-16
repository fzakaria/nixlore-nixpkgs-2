From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Mon, 16 May 2022 13:07:54 +0000
Message-ID: <172668.rc873704819@nixpkgs.nixlore.dev>
In-Reply-To: <172668.patch.fb4fc93a3eac@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev> <172668.patch.fb4fc93a3eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#discussion_r873704819
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -35,8 +35,15 @@ with lib;
>    # Enable sound in graphical iso's.
>    hardware.pulseaudio.enable = true;
>  
> -  # Spice guest additions
> -  services.spice-vdagentd.enable = true;
> +  # VM guest additions to improve host-guest interaction
> +  services.spice-vdagentd.enable = mkDefault true;

the other options don't use `mkDefault`, probably because this config is not intended to be used outside of the installer image. it should be consistent. i suggest to remove it
