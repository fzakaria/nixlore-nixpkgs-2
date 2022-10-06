From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: ROCK64 RAM init improvements
Date: Thu, 06 Oct 2022 21:52:50 +0000
Message-ID: <191538.rc989511390@nixpkgs.nixlore.dev>
In-Reply-To: <191538.rc973362861@nixpkgs.nixlore.dev>
References: <191538@nixpkgs.nixlore.dev> <191538.rc973362861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191538#discussion_r989511390
X-GitHub-Login: lorenz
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

I had a try at implementing this, but I struggled with where to put the function. There is a single callPackage in all-packages for these, which then get inherited up. So the only place I can see to put this is to put the function at the top together with buildUBoot and then call it twice. But that IMO makes the file relatively hard to read.
