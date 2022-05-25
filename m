From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Wed, 25 May 2022 21:14:57 +0000
Message-ID: <174473.rc882121354@nixpkgs.nixlore.dev>
In-Reply-To: <174473.rc882102492@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev> <174473.rc882102492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#discussion_r882121354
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

A constant value would not make sense here IMHO. Which value makes sense rather depends on the system and its configuration (i.e. number of cores and nix's max-jobs/cores): A value of 2.0 may be a good choice for a laptop but not for a big server with lots of CPU cores.
If max-jobs is set to the number of cores in the system, it could make sense to set `-l <number cores>` to avoid overly high system loads.
I would be interesting to know the motivation why `-l${NIX_BUILD_CORES}` was set here in the first place. Maybe @Ericson2314 knows more?
