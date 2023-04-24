From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.mkDerivation: New `intermediates` output
Date: Mon, 24 Apr 2023 05:21:41 +0000
Message-ID: <213817.rc1174786158@nixpkgs.nixlore.dev>
In-Reply-To: <213817.patch.2aca80999f9c@nixpkgs.nixlore.dev>
References: <213817@nixpkgs.nixlore.dev> <213817.patch.2aca80999f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213817#discussion_r1174786158
X-GitHub-Login: cdepillabout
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

Would you consider adding you guys as maintainers to this test?

Or potentially adding Mercury to https://github.com/NixOS/nixpkgs/blob/b03ac42b0734da3e7be9bf8d94433a5195734b19/maintainers/team-list.nix, and then making mercury the maintainer?
