From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Sat, 11 Nov 2023 04:01:41 +0000
Message-ID: <254405.rc1390116283@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1390116283
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -332,6 +332,16 @@ in
> [...]
> +              type = types.nullOr types.str;
> +              default = "https://channels.nixos.org/flake-registry.json";
> +              description = lib.mdDoc ''
> +                Path or URI of the global flake registry.
> +
> +                When empty, disables the global flake registry.
> +              '';
> +            };

Infuriating bug probably introduced by Nix itself recently: the config checker complains that `flake-registry` is set at all if flakes aren't enabled. This is pants at the best of times and more to the point, this would have to be special-cased in the config builder in nixpkgs to ignore it when it's the default. ughhhhh
