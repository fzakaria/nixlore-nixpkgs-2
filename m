From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sat, 09 Oct 2021 13:10:22 +0000
Message-ID: <136909.rc725486028@nixpkgs.nixlore.dev>
In-Reply-To: <136909.rc725330021@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev> <136909.rc725330021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#discussion_r725486028
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -212,11 +212,25 @@ rec {
> [...]
> +     other values or packages.
>    */
> -  literalExample = text: { _type = "literalExample"; inherit text; };
> +  literalExpression = text:
> +    if ! isString text then throw "literalExpression expects a string."
> +    else { _type = "literalExpression"; inherit text; };
> +
> +  literalExample = lib.warn "literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description." literalExpression;

We're also adding shims [in home-manager](https://github.com/nix-community/home-manager/pull/2371/commits/bdf8e925200a2693acb86c25de392caaeb27b9d4) so I don't think this will be enough of a problem to justify removing the warnings.
