From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.wiringPi: Add wiringpi as a dependency on aarch
Date: Tue, 18 Apr 2023 21:14:39 +0000
Message-ID: <226728.rc1170577589@nixpkgs.nixlore.dev>
In-Reply-To: <226728.rc1169955524@nixpkgs.nixlore.dev>
References: <226728@nixpkgs.nixlore.dev> <226728.rc1169955524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226728#discussion_r1170577589
X-GitHub-Login: MaxHearnden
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

The wiringPi.cabal file only adds wiringpi as a dependency on aarch and I will target the haskell-updates branch instead.

On x86 the package uses a dummy IO implementation for testing and wiringpi is specific to the raspberry pi (an arm sbc)

see https://github.com/ppelleti/hs-wiringPi/blob/master/wiringPi.cabal#L95-L96
