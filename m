From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Thu, 13 May 2021 00:05:32 +0000
Message-ID: <122705.rc631479484@nixpkgs.nixlore.dev>
In-Reply-To: <122705.rc631037238@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev> <122705.rc631037238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#discussion_r631479484
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
> @@ -15,5 +15,11 @@ in stdenv.mkDerivation {
> [...]
>    '';
>  
> -  inherit (haskellPackages.taffybar) meta;
> +  # For hacking purposes
> +  passthru.env = taffybarEnv;
> +
> +  # Will be faster to build the wrapper locally than to fetch it from a binary cache.
> +  preferLocalBuild = true;

OK. I fixed the comment and also added `allowSubstitutes=false` because these two flags seem to be commonly used together for trivial derivations which often need to be built locally.
