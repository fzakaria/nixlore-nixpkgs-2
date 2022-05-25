From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Wed, 25 May 2022 20:48:02 +0000
Message-ID: <174473.rc882102492@nixpkgs.nixlore.dev>
In-Reply-To: <174473.patch.4df989c80ba0@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev> <174473.patch.4df989c80ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#discussion_r882102492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1075,7 +1075,7 @@ buildPhase() {
>          # Old bash empty array hack
>          # shellcheck disable=SC2086
>          local flagsArray=(
> -            ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}

Did you think about setting this to ``-l 2.5`` or maybe ``-l 5.0``? I am not sure if that would make sense or not.
