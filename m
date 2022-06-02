From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phosh: allow fractional scaling
Date: Thu, 02 Jun 2022 01:54:34 +0000
Message-ID: <175872.rc887432671@nixpkgs.nixlore.dev>
In-Reply-To: <175872.patch.1d0649f9296d@nixpkgs.nixlore.dev>
References: <175872@nixpkgs.nixlore.dev> <175872.patch.1d0649f9296d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175872#discussion_r887432671
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
> @@ -78,7 +78,7 @@ let
>          description = ''
>            Display scaling factor.
>          '';
> -        type = types.nullOr types.ints.unsigned;
> +        type = types.nullOr (types.either types.ints.unsigned types.float);

A scaling factor of 0 doesn't make sense, does it?
```suggestion
        type = types.nullOr (
          types.addCheck
          (types.either types.int types.float)
          (x : x > 0)
        ) // {
          description = "null or positive integer or float"
        };
```
