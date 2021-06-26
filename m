From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 26 Jun 2021 03:53:56 +0000
Message-ID: <127736.rc659114310@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659031086@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659031086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659114310
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1053,23 +1065,26 @@ checkPhase() {
>      if [[ -z "${checkTarget:-}" ]]; then
>          #TODO(@oxij): should flagsArray influence make -n?
>          if make -n ${makefile:+-f $makefile} check >/dev/null 2>&1; then
> -            checkTarget=check
> +            checkTarget="check"

https://github.com/koalaman/shellcheck/wiki/SC2209
