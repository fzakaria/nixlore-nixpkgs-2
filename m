From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 04 Mar 2023 15:25:09 +0000
Message-ID: <218265.rc1125491346@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1125236419@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1125236419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125491346
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -62,19 +62,32 @@ let
> [...]
> +
> +  cudaArchitecturesString = strings.concatStringsSep ";" cudaArchitectures;
> +  minArch =
> +    let
> +      minArch' = builtins.head (builtins.sort builtins.lessThan cudaArchitectures);
> +    in
> +    # If this fails some day, something must've changed and we should re-validate our assumptions
> +    assert builtins.stringLength minArch' == 2;

Again, just for future stuff! We'd have until at least 2024 before this becomes a problem, and that's assuming they keep the same naming scheme.

My preference is to see this PR merged sooner rather than later so I can work on rebasing my PRs ;)
