From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] lib.sources.predicateFilter: init
Date: Wed, 15 Mar 2023 19:05:43 +0000
Message-ID: <221361.rc1137618430@nixpkgs.nixlore.dev>
In-Reply-To: <221361.patch.f7d267b476bc@nixpkgs.nixlore.dev>
References: <221361@nixpkgs.nixlore.dev> <221361.patch.f7d267b476bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221361#discussion_r1137618430
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -270,6 +270,19 @@ let
>        outPath = builtins.path { inherit filter name; path = origSrc; };
>      };
>  
> +  predicateFilter = { name ? "source", src, predicate }:
> +    let
> +      isFiltered = src ? _isLibCleanSourceWith;
> +      origSrc = if isFiltered then src.origSrc else src;

This duplicates `toSourceAttributes`. Please reuse that.
