From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Tue, 21 Feb 2023 22:10:26 +0000
Message-ID: <217568.rc1113619992@nixpkgs.nixlore.dev>
In-Reply-To: <217568.rc1113611374@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev> <217568.rc1113611374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#discussion_r1113619992
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1337,6 +1337,7 @@ installPhase() {
>  
>      # shellcheck disable=SC2086
>      local flagsArray=(
> +        ${enableParallelInstalling:+-j${NIX_BUILD_CORES}}

Switched to `draft` for now. Will try to extend it to (or at least audit for relevance):

- pkgs/development/tools/build-managers/bmake/setup-hook.sh
- pkgs/development/tools/build-managers/cmake/setup-hook.sh
- pkgs/development/tools/build-managers/ninja/setup-hook.sh
- pkgs/development/tools/build-managers/scons/setup-hook.sh
