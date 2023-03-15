From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: ROCK64 RAM init improvements
Date: Wed, 15 Mar 2023 22:31:17 +0000
Message-ID: <191538.rc1137838995@nixpkgs.nixlore.dev>
In-Reply-To: <191538.rc1136389878@nixpkgs.nixlore.dev>
References: <191538@nixpkgs.nixlore.dev> <191538.rc1136389878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191538#discussion_r1137838995
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -436,33 +436,29 @@ in {
> [...]
> +  # A special build with much lower memory frequency (666 vs 1600 MT/s) which
> +  # makes ROCK64 V2 boards stable. This is necessary because the DDR3 routing
> +  # on that revision is marginal and not uncoditionally stable at the specified
> +  # frequency. If your ROCK64 is unstable you can try this u-boot variant to
> +  # see if it works better for you. The only disadvantage is lowered memory
> +  # bandwidth.
> +  ubootRock64v2 = buildUBoot {
> +    prePatch = ''

Yup, this can be done, but would require adding a new argument to `buildUBoot`.
