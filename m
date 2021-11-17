From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: let overrideAttrs accept attrset OR function
Date: Wed, 17 Nov 2021 13:13:09 +0000
Message-ID: <146347.rc751227229@nixpkgs.nixlore.dev>
In-Reply-To: <146347.patch.074d047507f8@nixpkgs.nixlore.dev>
References: <146347@nixpkgs.nixlore.dev> <146347.patch.074d047507f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146347#discussion_r751227229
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

If you inline `f' attrs`, you can save some envs and closures.
According to the performance [report](https://github.com/NixOS/nixpkgs/pull/146347/checks?check_run_id=4235404519), `gc-heapSize` is up by 0.09%.
It seems fairly minor but these things add up, so I like to keep an eye out for changes to frequently called code.
