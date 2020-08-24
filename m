From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix ghcjs 8.6
Date: Mon, 24 Aug 2020 05:25:51 +0000
Message-ID: <96141.rc475349901@nixpkgs.nixlore.dev>
In-Reply-To: <96141@nixpkgs.nixlore.dev>
References: <96141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141#discussion_r475349901
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix b/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix
> @@ -1,11 +1,14 @@
> [...]
> +{ lib, haskellLib, fetchFromGitHub }:
>  
> -let inherit (haskellLib) doJailbreak dontHaddock;
> +let inherit (haskellLib) doJailbreak dontHaddock dontCheck;
>  in self: super: {
> +  ghcjs = super.ghcjs.override {
> +    shelly = super.shelly_1_8_1;
> +  };

GHC 8.6.5 is used as the "boot" GHC for GHCJS. At some point, the `shelly` dependency was upgraded to 1.9.0, which introduced a breaking change in the API. `ghcjs` works fine with `shelly` 1.8.1.
