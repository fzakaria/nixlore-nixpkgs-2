From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: add meta
Date: Sat, 16 Jan 2021 17:54:23 +0000
Message-ID: <109553.rc558983384@nixpkgs.nixlore.dev>
In-Reply-To: <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
References: <109553@nixpkgs.nixlore.dev> <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109553#discussion_r558983384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -7,7 +7,7 @@ let
>    fetchElmDeps = import ./fetchElmDeps.nix { inherit stdenv lib fetchurl; };
>  
>    hsPkgs = haskell.packages.ghc883.override {
> -    overrides = self: super: with haskell.lib;
> +    overrides = self: super: with haskell.lib; with stdenv.lib;

```suggestion
    overrides = self: super: with haskell.lib; with lib;
```

by recent contribution change.
