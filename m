From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: let overrideAttrs accept attrset OR function
Date: Wed, 17 Nov 2021 19:15:54 +0000
Message-ID: <146347.rc751561062@nixpkgs.nixlore.dev>
In-Reply-To: <146347.rc751227229@nixpkgs.nixlore.dev>
References: <146347@nixpkgs.nixlore.dev> <146347.rc751227229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146347#discussion_r751561062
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

Actually it won't let me, so I'll just go old school.

Starting with

```
      overrideAttrs = f: let
        f' =
          if builtins.typeOf f == "set"
          then (if lib.hasAttr "__functor" f then f else (_: f))
          else f;
      in stdenv.mkDerivation (attrs // (f' attrs));
```

then inline `f'`, saving a scope (envs in the perf report)

```
      overrideAttrs = f: stdenv.mkDerivation (attrs // ((if builtins.typeOf f == "set"
          then (if lib.hasAttr "__functor" f then f else (_: f))
          else f) attrs));
```

then apply arg `attrs`

```
      overrideAttrs = f: stdenv.mkDerivation (attrs // ((if builtins.typeOf f == "set"
          then (if lib.hasAttr "__functor" f then f attrs else (_: f) attrs)
          else f attrs)));
```

apply the constant function

```
      overrideAttrs = f: stdenv.mkDerivation (attrs // ((if builtins.typeOf f == "set"
          then (if lib.hasAttr "__functor" f then f attrs else f)
          else f attrs)));
```

remove redundant parentheses, format

```
      overrideAttrs = f: stdenv.mkDerivation (attrs // (
          if builtins.typeOf f == "set"
          then (if lib.hasAttr "__functor" f then f attrs else f)
          else f attrs));
```

avoid an attr selection `lib.hasAttr`


```
      overrideAttrs = f: stdenv.mkDerivation (attrs // (
          if builtins.typeOf f == "set"
          then (if f?__functor then f attrs else f)
          else f attrs));
```
