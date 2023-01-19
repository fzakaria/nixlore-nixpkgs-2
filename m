From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.FailT: unbreak
Date: Thu, 19 Jan 2023 09:22:42 +0000
Message-ID: <211511.rc1080997604@nixpkgs.nixlore.dev>
In-Reply-To: <211511.rc1080811702@nixpkgs.nixlore.dev>
References: <211511@nixpkgs.nixlore.dev> <211511.rc1080811702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211511#discussion_r1080997604
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2173,6 +2173,15 @@ self: super: {
> [...]
>    }) super.conduit-aeson;
>  
> +  # Ships a broken Setup.hs
> +  # https://github.com/lehins/FailT/issues/1
> +  FailT = overrideCabal (drv: {
> +    postPatch = ''
> +      ${drv.postPatch or ""}
> +      rm Setup.hs

Yes, my plan was to just drop the broken flag in the next iteration.
