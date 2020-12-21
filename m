From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gitit: jailbreak
Date: Mon, 21 Dec 2020 09:40:03 +0000
Message-ID: <107274.rc546603697@nixpkgs.nixlore.dev>
In-Reply-To: <107274.rc546500496@nixpkgs.nixlore.dev>
References: <107274@nixpkgs.nixlore.dev> <107274.rc546500496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107274#discussion_r546603697
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1165,7 +1165,10 @@ self: super: {
>    cabal-install-parsers = dontCheck super.cabal-install-parsers;
>  
>    # gitit is unbroken in the latest release
> -  gitit = markUnbroken super.gitit;
> +  # version constraints break the build, so
> +  # we jailbreak until the next release
> +  # to avoid to add >= 4 patches
> +  gitit = doJailbreak (markUnbroken super.gitit);

Done!
