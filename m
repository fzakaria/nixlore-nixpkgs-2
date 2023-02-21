From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Tue, 21 Feb 2023 23:43:46 +0000
Message-ID: <217568.rc1113681212@nixpkgs.nixlore.dev>
In-Reply-To: <217568.rc1113611374@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev> <217568.rc1113611374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#discussion_r1113681212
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

Attempted to cover:
    - cmake (enabled by default, similar to builds)
    - ninja (set parallelism explicitly, don't rely on default)
    - bmake (enable when requested)
    - scons (enable when requested)
    - meson (set parallelism explicitly, don't rely on default)
    - waf (set parallelism explicitly, don't rely on default)
    - qmake-4/5/6 (enable by default, similar to builds)
    - xorg (always enable, similar to builds)
