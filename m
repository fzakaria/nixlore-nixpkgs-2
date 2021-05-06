From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 21:25:06 +0000
Message-ID: <121839.rc627774771@nixpkgs.nixlore.dev>
In-Reply-To: <121839.rc627341614@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.rc627341614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627774771
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
> @@ -0,0 +1,21 @@
> +let
> +  nixpkgs = import ../../..;
> +  inherit (nixpkgs {}) pkgs lib;

Have you tested that? I am uncertain as to why that would be happening.

We evaluate the package set twice once with allowBroken once without. When `Euterpea` doesn‘t build on x86_64-linux it wouldn‘t exist in both package sets so it shouldn‘t be in their difference either.

I may well be getting this wrong. If so I declare that I am confused and something is not working as I think it is. (Or I have written other code than I thought I wrote?)
