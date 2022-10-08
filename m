From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sat, 08 Oct 2022 22:58:46 +0000
Message-ID: <181764.rc990705801@nixpkgs.nixlore.dev>
In-Reply-To: <181764.rc990704423@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev> <181764.rc990704423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r990705801
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2531,6 +2531,34 @@ self: super: {
> [...]
> +  }) super.Unixutils;
> +
> +  xmonad-utils = overrideCabal (drv: {
> +    librarySystemDepends = [
> +      pkgs.libxcrypt
> +    ];
> +  }) super.xmonad-utils;
> +

I think we can save ourselves quite a bit of work by adding a rule to `cabal2nix` that causes it to pick `libxcrypt` if it sees:

```cabal
   extra-libraries:  crypt
```

This could be as easy as changing [this line](https://github.com/NixOS/cabal2nix/blob/3a2abb2e24afe70da2e384f27ebc358ee9e0ebd3/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L39).
