From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.mkDerivation: New `intermediates` output
Date: Mon, 24 Apr 2023 17:12:09 +0000
Message-ID: <213817.rc1175575330@nixpkgs.nixlore.dev>
In-Reply-To: <213817.rc1174786158@nixpkgs.nixlore.dev>
References: <213817@nixpkgs.nixlore.dev> <213817.rc1174786158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213817#discussion_r1175575330
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/incremental/default.nix b/pkgs/test/haskell/incremental/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  #
> +  # GHC will then naturally pick up and reuse these products, making this build
> +  # complete much more quickly than the previous one.
> +  turtle-incremental-build = overrideCabal (drv: {
> +    previousIntermediates = turtle-full-build-with-incremental-output.intermediates;
> +  }) turtle;
> +in
> +  turtle-incremental-build

Done. Can you check that I added the maintainers correctly?
