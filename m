From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Wed, 25 May 2022 15:12:14 +0000
Message-ID: <150771.rc881779020@nixpkgs.nixlore.dev>
In-Reply-To: <150771.rc775030038@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.rc775030038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r881779020
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -123,6 +123,55 @@ rec {
> [...]
> +
> +      singleAtom = nullOr (oneOf [
> +        bool
> +        int
> +        float
> +        str
> +      ]) // {
> +        description = "atom (null, bool, int, float or string)";

> In presumable order of likelihood.

I used the same order as ini. Should I modify both?

> make this type overridable as a parameter?

how would the conversion to string work?

> make this type reusable elsewhere?

This is slightly different from others because it only allows top-level definitions

> add path?

maybe? we should check why it wasn't added to other formats
