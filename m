From: "piyush-kurur" <piyush-kurur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Override parallel build of raaz due to backpack issues
Date: Mon, 17 Jan 2022 11:14:36 +0000
Message-ID: <155361.rc785870000@nixpkgs.nixlore.dev>
In-Reply-To: <155361.rc785863260@nixpkgs.nixlore.dev>
References: <155361@nixpkgs.nixlore.dev> <155361.rc785863260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155361#discussion_r785870000
X-GitHub-Login: piyush-kurur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2216,6 +2216,16 @@ self: super: {
> [...]
> +  # raaz-0.3 onwards uses backpack and it does not play nicely with
> +  # parallel builds using -j
> +  #
> +  # See: https://gitlab.haskell.org/ghc/ghc/-/issues/17188
> +  #
> +  # Overwrite the build cores
> +  raaz = overrideCabal (drv: {
> +    maxBuildCores=1;

Will make the change and push
