From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Mon, 20 Nov 2023 18:15:18 +0000
Message-ID: <259070.rc1399576223@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1398761089@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1398761089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1399576223
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
> @@ -32,7 +32,7 @@ if [[ -n "${hardeningEnableMap[fortify3]-}" ]]; then
>  fi
>  
>  if (( "${NIX_DEBUG:-0}" >= 1 )); then
> -  declare -a allHardeningFlags=(fortify stackprotector pie pic strictoverflow format)
> +  declare -a allHardeningFlags=(fortify fortify3 stackprotector pie pic strictoverflow format)

That is a very good question. It predates me, but it's also missing `bindnow` so presumably this debug statement was meant to only print the cc-wrapper-related flags and not the bintools ones?
