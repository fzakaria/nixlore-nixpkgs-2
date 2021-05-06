From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 19:09:01 +0000
Message-ID: <121839.rc627695046@nixpkgs.nixlore.dev>
In-Reply-To: <121839.rc627341614@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.rc627341614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627695046
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
> @@ -0,0 +1,21 @@
> +let
> +  nixpkgs = import ../../..;
> +  inherit (nixpkgs {}) pkgs lib;

>  Note that I think that the code as it is does not have false positives caused by allowUnfree e.g. I think.

That is not true, it has all the issues I mentioned. It is not very noticeable since most packages support `x86_64-linux`. As an example, if you pass `localSystem = "x86_64-linux"` to your expression, it will contain (among other unsupported packages) `Euterpea` which is not broken nor are any of its dependencies.
