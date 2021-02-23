From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 14:27:23 +0000
Message-ID: <114024.rc581080021@nixpkgs.nixlore.dev>
In-Reply-To: <114024.rc581039328@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.rc581039328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r581080021
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -18,7 +25,7 @@ in {
>  
>      hardware.steam-hardware.enable = true;
>  
> -    environment.systemPackages = [ pkgs.steam ];
> +    environment.systemPackages = [ steam steam.run ];

All the changes to `programs.steam` are there to pass system graphics drivers down to Steam's expression, which in turn passes them to build-fhsuserenv-bubblewrap, adding them to the ld cache that will be created in the container. This is also the part I alluded to in

> find a better way to pass the system's drivers in a way that pressure-vessel will find them, allowing steam to be added and work without activating the module

Plus, `steam.run` was added as a convenience, since to add that manually the user would have to replicate the logic of the module.
