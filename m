From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Fri, 15 Jul 2022 08:54:37 +0000
Message-ID: <174473.rc921960782@nixpkgs.nixlore.dev>
In-Reply-To: <174473.rc882102492@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev> <174473.rc882102492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#discussion_r921960782
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1075,7 +1075,7 @@ buildPhase() {
>          # Old bash empty array hack
>          # shellcheck disable=SC2086
>          local flagsArray=(
> -            ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}

Isn't `-l${NIX_BUILD_CORES}` a good protection against overloading/DoS-ing build machines? Maybe it could be configurable at runtime, but I personally think the default is good.
