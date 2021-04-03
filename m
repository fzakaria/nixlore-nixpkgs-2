From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell-modules: Fixes build for beam-* and postgresql-simple-migration
Date: Sat, 03 Apr 2021 22:39:29 +0000
Message-ID: <118434.rc606718668@nixpkgs.nixlore.dev>
In-Reply-To: <118434.r627490721@nixpkgs.nixlore.dev>
References: <118434@nixpkgs.nixlore.dev> <118434.r627490721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118434#discussion_r606718668
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1027,10 +1027,16 @@ self: super: {
> [...]
> +  beam-core = doJailbreak super.beam-core;
> +
> +  # Aeson dependency version bound not satifised but it builds fine without it
> +  beam-migrate = doJailbreak super.beam-migrate;
> +
> +  # dontcheck: Even though pg_ctl command is provided during tests it doesn't work.
> +  beam-postgres = doJailbreak (dontCheck (overrideCabal super.beam-postgres (drv: {
>      testToolDepends = (drv.testToolDepends or []) ++ [pkgs.postgresql];

I think it's time to simplify this :) How about:

```suggestion
  beam-postgres = overrideCabal super.beam-postgres (drv: {
    jailbreak = true;
    doCheck = false;
    testToolDepends = (drv.testToolDepends or []) ++ [pkgs.postgresql];
```
