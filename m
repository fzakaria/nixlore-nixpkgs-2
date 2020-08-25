From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable trifecta tests on AArch64, as they tend to fail and prevent the build
Date: Tue, 25 Aug 2020 12:32:16 +0000
Message-ID: <96271.rc476411446@nixpkgs.nixlore.dev>
In-Reply-To: <96271.patch.90c768fc8f92@nixpkgs.nixlore.dev>
References: <96271@nixpkgs.nixlore.dev> <96271.patch.90c768fc8f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96271#discussion_r476411446
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -375,6 +375,7 @@ self: super: {
>    tickle = dontCheck super.tickle;
>    tpdb = dontCheck super.tpdb;
>    translatable-intset = dontCheck super.translatable-intset;
> +  trifecta = if (pkgs.stdenv.hostPlatform.isAarch64) then dontCheck super.trifecta else super.trifecta; # affected by this bug https://gitlab.haskell.org/ghc/ghc/-/issues/15275#note_295461

```suggestion
  trifecta = if pkgs.stdenv.hostPlatform.isAarch64 then dontCheck super.trifecta else super.trifecta; # affected by this bug https://gitlab.haskell.org/ghc/ghc/-/issues/15275#note_295461
```
