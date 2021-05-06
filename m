From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 11:43:54 +0000
Message-ID: <121839.rc627343966@nixpkgs.nixlore.dev>
In-Reply-To: <121839.rc627341614@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.rc627341614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627343966
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
> @@ -0,0 +1,21 @@
> +let
> +  nixpkgs = import ../../..;
> +  inherit (nixpkgs {}) pkgs lib;

For unsupported system we kind of need to come up with a solution, since it involves a similar problem as marking stuff as broken unfortunately.

What I've been doing until now is adding reverse dependencies to unsupported systems. The problem is not as bad here as for marking stuff as broken, so I think we can hold off on a “proper” solution for this.
