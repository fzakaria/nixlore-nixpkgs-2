From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Sat, 03 Dec 2022 16:36:05 +0000
Message-ID: <204178.rc1038806035@nixpkgs.nixlore.dev>
In-Reply-To: <204178.rc1038805490@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev> <204178.rc1038805490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#discussion_r1038806035
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
> @@ -31,7 +31,11 @@ let
>  in
>  
>  {
> -  nix.registry.nixpkgs.flake.outPath = builtins.path { name = "source"; path = pkgs.path; };
> +  nix.registry.nixpkgs.to = {
> +    type = "path";
> +    path = nixpkgs;

Your message ends abruptly. If there's a good reason to keep this, I'd like to know.

As far as I can tell, `cleanSource` outputs a path named `source` so this is unnecessary.
