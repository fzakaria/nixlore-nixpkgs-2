From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Thu, 30 Nov 2023 23:00:01 +0000
Message-ID: <259070.rc1411391213@nixpkgs.nixlore.dev>
In-Reply-To: <259070.rc1398761089@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev> <259070.rc1398761089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#discussion_r1411391213
X-GitHub-Login: ghost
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

~BTW it would be awesome if this list of flags could be changed without causing rebuilds for `NIX_DEBUG=0` (which is the default).~

Edit: nevermind, this is `cc-wrapper`, I thought it was `bintools-wrapper`.  I'm working on a PR which will accomplish this.
