From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Thu, 08 Jul 2021 11:08:10 +0000
Message-ID: <129427.rc666095326@nixpkgs.nixlore.dev>
In-Reply-To: <129427.rc665900619@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.rc665900619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r666095326
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/basic-eval.yml b/.github/workflows/basic-eval.yml
> @@ -0,0 +1,20 @@
> [...]
> +  tests:
> +    runs-on: ubuntu-latest
> +    # we don't limit this action to only NixOS repo since the checks are cheap and useful developer feedback
> +    steps:
> +    - uses: actions/checkout@v2
> +    - uses: cachix/install-nix-action@v13
> +    # explicit list of supportedSystems is needed until aarch64-darwin becomes part of the trunk jobset
> +    - run: nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks --arg supportedSystems '[ "aarch64-darwin" "aarch64-linux" "x86_64-linux" "x86_64-darwin"  ]'

> Would gives us a build matrix a 4x speedup here?

Not entirely since there's overhead of the job doing other checks as well.

I'm a bit hestiant to do that not to hit the jobs limit on our repo.
