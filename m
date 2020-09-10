From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] haskellPackages.hakyll: fix build
Date: Thu, 10 Sep 2020 00:36:30 +0000
Message-ID: <97563.rc485995451@nixpkgs.nixlore.dev>
In-Reply-To: <97563.patch.2be6b34280a0@nixpkgs.nixlore.dev>
References: <97563@nixpkgs.nixlore.dev> <97563.patch.2be6b34280a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97563#discussion_r485995451
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -144,7 +144,22 @@ self: super: {
>      then dontCheck (overrideCabal super.hakyll (drv: {
>        testToolDepends = [];
>      }))
> -    else super.hakyll;
> +    else overrideCabal super.hakyll {
> +      patches = [

I think this only applies the patches if built on non-darwin?  Is this logic correct?
