From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Tue, 12 Jul 2022 19:36:20 +0000
Message-ID: <181242.rc919340754@nixpkgs.nixlore.dev>
In-Reply-To: <181242.rc919182979@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.rc919182979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r919340754
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
> @@ -139,4 +139,10 @@ self: super: {
> [...]
>    # https://github.com/awakesecurity/spectacle/issues/49
>    spectacle = doDistribute (markUnbroken super.spectacle);
> +
> +  # fails on missing doccheck dependency on ghc < 9.0
> +  autodocodec = dontCheck super.autodocodec;
> +
> +  # test dependency sydtest is broken
> +  cabal2json = dontCheck super.cabal2json;

It's a version conflict problem, likely introduced by our 2nix strategy. Not sure if reporting that upstream makes any sense?
Here the error:
```
sydtest>     This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
sydtest>       package safe-coloured-text-terminfo (safe-coloured-text-terminfo-0.0.0.0-2HeLg8kUnwOGIkU7KlhuP) requires safe-coloured-text-0.1.0.0-BKgZSUgXMWV6HniKZGXuey
sydtest>       package sydtest (sydtest-0.11.0.0) requires safe-coloured-text-0.2.0.1-6O7WFEWsxZ6Jojc9khvXGd
sydtest>       package sydtest (sydtest-0.11.0.0) requires safe-coloured-text-0.2.0.1-6O7WFEWsxZ6Jojc9khvXGd
sydtest>       package sydtest (sydtest-0.11.0.0) requires safe-coloured-text-0.2.0.1-6O7WFEWsxZ6Jojc9khvXGd
sydtest>       package autodocodec-yaml (autodocodec-yaml-0.2.0.0-2jM0YjpBKVy79LxilwhM3x) requires safe-coloured-text-0.2.0.1-6O7WFEWsxZ6Jojc9khvXGd
```
