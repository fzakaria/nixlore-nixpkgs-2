From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Thu, 29 Apr 2021 17:25:27 +0000
Message-ID: <120249.rc623250529@nixpkgs.nixlore.dev>
In-Reply-To: <120249.rc619773920@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.rc619773920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r623250529
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell-setBuildTarget/default.nix b/pkgs/test/haskell-setBuildTarget/default.nix
> @@ -0,0 +1,26 @@
> +{ pkgs, haskellPackages }: with pkgs.haskell.lib;
> +
> +
> +let
> +  drv     = haskellPackages.callCabal2nix "haskell-setBuildTarget" ./. {};

`callCabal2nix` just runs `cabal2nix` and uses imports the resulting `.nix` source file. You can just generate that file once by running the program manually.
