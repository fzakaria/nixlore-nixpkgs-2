From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Thu, 17 Feb 2022 18:35:21 +0000
Message-ID: <158781.rc809353383@nixpkgs.nixlore.dev>
In-Reply-To: <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev> <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#discussion_r809353383
X-GitHub-Login: roberth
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

Putting `extend` in `final` is conceptually not valid. It should be a separate parameter.

(It's the kind of code you end up with when trying to stick too close to past patterns, as in #119942)
