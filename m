From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.wiringPi: Add wiringpi as a dependency on aarch
Date: Tue, 18 Apr 2023 12:23:50 +0000
Message-ID: <226728.rc1169955524@nixpkgs.nixlore.dev>
In-Reply-To: <226728.patch.978694162abf@nixpkgs.nixlore.dev>
References: <226728@nixpkgs.nixlore.dev> <226728.patch.978694162abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226728#discussion_r1169955524
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
> @@ -38,6 +38,11 @@ self: super: {
>    happy = dontCheck super.happy;
>    happy_1_19_12 = doDistribute (dontCheck super.happy_1_19_12);
>  
> +  # add arm specific library
> +  wiringPi = overrideCabal ({librarySystemDepends ? [], ...}: {
> +    librarySystemDepends = librarySystemDepends ++ [pkgs.wiringpi];

Why is this only needed on aarch?  I'm kinda surprised, I would have thought it would have been needed on all platforms, and it would be picked up automatically.

Also, we generally ask for Haskell-related PRs to go to the `haskell-updates` branch.
