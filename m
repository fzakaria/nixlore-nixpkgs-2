From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Tue, 21 Feb 2023 21:59:07 +0000
Message-ID: <217568.rc1113611374@nixpkgs.nixlore.dev>
In-Reply-To: <217568.patch.69cf5181c31c@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev> <217568.patch.69cf5181c31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#discussion_r1113611374
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1337,6 +1337,7 @@ installPhase() {
>  
>      # shellcheck disable=SC2086
>      local flagsArray=(
> +        ${enableParallelInstalling:+-j${NIX_BUILD_CORES}}

Are there other build systems we should be supporting this in?  Ninja, for example?
