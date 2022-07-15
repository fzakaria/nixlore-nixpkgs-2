From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Fri, 15 Jul 2022 10:07:07 +0000
Message-ID: <174473.rc922018769@nixpkgs.nixlore.dev>
In-Reply-To: <174473.rc882102492@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev> <174473.rc882102492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#discussion_r922018769
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1075,7 +1075,7 @@ buildPhase() {
>          # Old bash empty array hack
>          # shellcheck disable=SC2086
>          local flagsArray=(
> -            ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}

I am not able to run builds with `cores = 64` because the OOM killer is invoked:

![Screen Shot 2022-07-15 at 06 05 27](https://user-images.githubusercontent.com/543423/179202089-0942f6b6-5769-4664-9c57-ade525893446.png)

If I run the builds with `cores = 8`, `-j8 -l8` will be passed to `make`. This is not good because the system has a load average higher than 8, which causes the builds to slow to a crawl.
