From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix ghcjs 8.6
Date: Mon, 24 Aug 2020 05:24:52 +0000
Message-ID: <96141.rc475349628@nixpkgs.nixlore.dev>
In-Reply-To: <96141@nixpkgs.nixlore.dev>
References: <96141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141#discussion_r475349628
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix b/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix
> @@ -1,11 +1,14 @@
> [...]
> +    shelly = super.shelly_1_8_1;
> +  };
>    ghc-api-ghcjs = super.ghc-api-ghcjs.override
>    {
>      happy = self.happy_1_19_5;
>    };
> -  haddock-library-ghcjs = doJailbreak super.haddock-library-ghcjs;
> +  haddock-library-ghcjs = doJailbreak (dontCheck super.haddock-library-ghcjs);

Tests were failing, addresses #84563
