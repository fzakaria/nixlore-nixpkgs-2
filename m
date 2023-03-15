From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Wed, 15 Mar 2023 19:09:36 +0000
Message-ID: <221361.rc1137621796@nixpkgs.nixlore.dev>
In-Reply-To: <221361.patch.f7d267b476bc@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev> <221361.patch.f7d267b476bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#discussion_r1137621796
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -270,6 +270,19 @@ let
> [...]
> +      origSrc = if isFiltered then src.origSrc else src;
> +      removeBase = lib.path.subpath.removePrefix (lib.path.deconstructPath origSrc).subpath;
> +    in lib.cleanSourceWith {
> +      inherit name src;
> +      filter = absolutePath: type:
> +        assert lib.isString absolutePath;
> +        let subpath = removeBase (lib.substring 1 (-1) absolutePath);
> +        in predicate { inherit type subpath; };

This alternate implementation of the filter function blocks composability with the other functions. Both styles of filter function can be supported across the api, by extending the normalized representation that is returned by `toSourceAttributes`. Instead of the current `filter` attribute, it could have three attributes: `absFilter`, `relFilter` and `preferRelFilter`.
