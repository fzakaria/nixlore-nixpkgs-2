From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Wed, 25 May 2022 18:43:35 +0000
Message-ID: <150771.rc881997221@nixpkgs.nixlore.dev>
In-Reply-To: <150771.rc775030600@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.rc775030600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r881997221
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -123,6 +123,55 @@ rec {
> [...]
> +        else if listToValue != null then
> +          coercedTo singleAtom lib.singleton (nonEmptyListOf singleAtom) // {
> +            description = singleAtom.description + " or a non-empty list of them";
> +          }
> +        else
> +          singleAtom;
> +
> +    in attrsOf atom;

Type descriptions are singular now. Maybe it's not that bad anymore.
