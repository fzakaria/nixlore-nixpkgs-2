From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: let overrideAttrs accept attrset OR function
Date: Wed, 17 Nov 2021 18:41:21 +0000
Message-ID: <146347.rc751536634@nixpkgs.nixlore.dev>
In-Reply-To: <146347.rc751227229@nixpkgs.nixlore.dev>
References: <146347@nixpkgs.nixlore.dev> <146347.rc751227229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146347#discussion_r751536634
X-GitHub-Login: MatthewCroughan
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

@roberth Can you make a Github suggestion that implements this change?
