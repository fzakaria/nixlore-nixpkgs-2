From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: let overrideAttrs accept attrset OR function
Date: Thu, 18 Nov 2021 14:50:16 +0000
Message-ID: <146347.rc752316566@nixpkgs.nixlore.dev>
In-Reply-To: <146347.rc751227229@nixpkgs.nixlore.dev>
References: <146347@nixpkgs.nixlore.dev> <146347.rc751227229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146347#discussion_r752316566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -378,7 +378,12 @@ in
> [...]
>    ({
> -     overrideAttrs = f: stdenv.mkDerivation (attrs // (f attrs));
> +      overrideAttrs = f: let
> +        f' =
> +          if builtins.typeOf f == "set"
> +          then (if lib.hasAttr "__functor" f then f else (_: f))
> +          else f;
> +      in stdenv.mkDerivation (attrs // (f' attrs));

In that case, use de Morgan's law, to remove a _not_.

```nix
      overrideAttrs = f: stdenv.mkDerivation (attrs // (
          if builtins.isFunction f || f?__functor
          then f attrs
          else f));
```

I strongly recommend removing the whitespace around `?` just like we do with `.`. The spaces make it look like a normal binary operator, which it is not, because the rhs is an identifier, not a variable reference (or any other kind of expression).

I don't know how boolean logic affects performance compared to double if-then-else, but it is more legible.
