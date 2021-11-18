From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: let overrideAttrs accept attrset OR function
Date: Thu, 18 Nov 2021 14:42:48 +0000
Message-ID: <146347.rc752308931@nixpkgs.nixlore.dev>
In-Reply-To: <146347.rc751227229@nixpkgs.nixlore.dev>
References: <146347@nixpkgs.nixlore.dev> <146347.rc751227229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146347#discussion_r752308931
X-GitHub-Login: jtojnar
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

Maybe even

```nix
      overrideAttrs = f: stdenv.mkDerivation (attrs // (
          if builtins.isAttrs f && !f ? __functor
          then f
          else f attrs));
```
