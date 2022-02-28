From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Mon, 28 Feb 2022 23:55:37 +0000
Message-ID: <158781.rc816342798@nixpkgs.nixlore.dev>
In-Reply-To: <158781.rc809353383@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev> <158781.rc809353383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#discussion_r816342798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -110,4 +110,94 @@ rec {
> [...]
> +    Creates an overridable attrset with encapsulation.
> +
> +    This is like `makeExtensible`, but only the `public` attribute of the fixed
> +    point is returned.
> +
> +    Synopsis:
> +
> +        r = encapsulate (final@{extend, ...}: {

> Putting `extend` in `final` is conceptually not valid. It should be a separate parameter.

I believe this comes from the discussion in https://github.com/NixOS/nixpkgs/pull/157056#discussion_r809325176? If so, I think the concerns there have been cleared
