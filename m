From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Fri, 15 Jul 2022 11:20:26 +0000
Message-ID: <174473.rc922073289@nixpkgs.nixlore.dev>
In-Reply-To: <174473.rc882102492@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev> <174473.rc882102492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#discussion_r922073289
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1075,7 +1075,7 @@ buildPhase() {
>          # Old bash empty array hack
>          # shellcheck disable=SC2086
>          local flagsArray=(
> -            ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}

> Isn't `-l${NIX_BUILD_CORES}` a good protection against overloading/DoS-ing build machines? Maybe it could be configurable at runtime, but I personally think the default is good.

It is certainly a protection against overloading. However, the question if it is an efficient protection. The default may be good for the main Hydra build farm. On servers with mixed load, this default does not work not work well: E.g.: on a 48 core machine which dedicates half of its cores to a constant, non-build load, and the other half to nix-build jobs, this results in the named problem of gross under utilization. Running nix with `-l24` will not result in the desired result of using 24 cores for the build job, but in nix (or `make`) to only use a single core.
