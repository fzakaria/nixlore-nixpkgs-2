From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 11:40:15 +0000
Message-ID: <121839.rc627341614@nixpkgs.nixlore.dev>
In-Reply-To: <121839.patch.7f236bd4b245@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.patch.7f236bd4b245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627341614
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
> @@ -0,0 +1,21 @@
> +let
> +  nixpkgs = import ../../..;
> +  inherit (nixpkgs {}) pkgs lib;

We need to pass a `config` here to make sure we don't get false positives by allowing the following things:

* `allowUnsupportedSystem`
* `allowUnfree`
* `allowInsecurePredicate = _: true;`

Not sure if I missed anything.
