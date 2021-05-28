From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Small option type adjustments
Date: Fri, 28 May 2021 18:34:22 +0000
Message-ID: <124404.rc641739633@nixpkgs.nixlore.dev>
In-Reply-To: <124404.rc639022134@nixpkgs.nixlore.dev>
References: <124404@nixpkgs.nixlore.dev> <124404.rc639022134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124404#discussion_r641739633
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
> @@ -119,7 +119,7 @@ in
>        };
>  
>        dataDir = mkOption {
> -        type        = types.str;
> +        type        = types.path;

it's nix's default behavior if people pass `./.` to the options, then nix will add that path to the nix store, then substitute the value with the absolute path to the nix store object.
