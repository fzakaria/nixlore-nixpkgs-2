From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 12:56:54 +0000
Message-ID: <122705.rc631015560@nixpkgs.nixlore.dev>
In-Reply-To: <122705.patch.c46059f732af@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev> <122705.patch.c46059f732af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#discussion_r631015560
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
> @@ -15,5 +15,11 @@ in stdenv.mkDerivation {
>        --set NIX_GHC "${taffybarEnv}/bin/ghc"
>    '';
>  
> -  inherit (haskellPackages.taffybar) meta;
> +  # For hacking purposes
> +  passthru.env = taffybarEnv;
> +
> +  # Will be faster to build the wrapper locally then to fetch it from a binary cache.

```suggestion
  # Will be faster to build the wrapper locally than to fetch it from a binary cache.
```
