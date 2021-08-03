From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bash: default to 5
Date: Tue, 03 Aug 2021 02:03:43 +0000
Message-ID: <131681.rc681380078@nixpkgs.nixlore.dev>
In-Reply-To: <131681.rc680877778@nixpkgs.nixlore.dev>
References: <131681@nixpkgs.nixlore.dev> <131681.rc680877778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131681#discussion_r681380078
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -7,6 +7,8 @@ if [ -n "${BASH_VERSINFO-}" ] && [ "${BASH_VERSINFO-}" -lt 4 ]; then
>      exit 1
>  fi
>  
> +set -x

that is a leftover from my debugging. Sorry for leaving that!
For some reason I can't get it to work with NIX_DEBUG, so I just forcefully added it.
My bad. Removing it from the commit

I'm under fish shell and just doing
`env NIX_DEBUG=10 nix-build ...`
doesn't work. When I try to echo NIX_DEBUG in setup.sh it exits with an unbound variable error. Maybe the way to enable NIX_DEBUG is with the `-vvv` flag. I have to say I don't know here.
