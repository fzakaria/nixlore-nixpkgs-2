From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add declarative.extraOptions
Date: Wed, 28 Jul 2021 08:43:36 +0000
Message-ID: <131737.rc678099836@nixpkgs.nixlore.dev>
In-Reply-To: <131737.patch.6416b3a94107@nixpkgs.nixlore.dev>
References: <131737@nixpkgs.nixlore.dev> <131737.patch.6416b3a94107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131737#discussion_r678099836
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -335,10 +337,21 @@ in {
> [...]
>                };
> -
>              };
>            }));
>          };
> +
> +        extraOptions = mkOption {
> +          type = types.attrs;

maybe something like `(pkgs.formats.json {}).type` would be cooler? so stuff can be defined at multiple locations?
