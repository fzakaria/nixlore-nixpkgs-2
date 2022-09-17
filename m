From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: ROCK64 RAM init improvements
Date: Sat, 17 Sep 2022 00:01:45 +0000
Message-ID: <191538.rc973510024@nixpkgs.nixlore.dev>
In-Reply-To: <191538.rc973362861@nixpkgs.nixlore.dev>
References: <191538@nixpkgs.nixlore.dev> <191538.rc973362861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191538#discussion_r973510024
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -436,33 +436,30 @@ in {
> [...]
> +
> +  # A special build with much lower memory frequency (666 vs 1600 MT/s) which
> +  # makes ROCK64 V2 boards stable. This is necessary because the DDR3 routing
> +  # on that revision is marginal and not uncoditionally stable at the specified
> +  # frequency. If your ROCK64 is unstable you can try this u-boot variant to
> +  # see if it works better for you. The only disadvantage is lowered memory
> +  # bandwidth.
> +  ubootRock64v2 = buildUBoot {

If you want to further improve eval-time robustness, it could be checked with either an attrset of valid values, or couple of `if`s. Otherwise it would fail during a needless attempt at building, which is still probably fine.
