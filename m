From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Thu, 12 Aug 2021 16:19:45 +0000
Message-ID: <133258.rc687895291@nixpkgs.nixlore.dev>
In-Reply-To: <133258.rc685996977@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.rc685996977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r687895291
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -1,76 +1,114 @@
> [...]
> +      # Default is just "double", but SSE2 is available on all x86_64 CPUs.
> +      "-DLIBINT2_REALTYPE=${if enableAVX
> +        then "libint2::simd::VectorAVXDouble"
> +        else "libint2::simd::VectorSSEDouble"}"
> +    ];
> +
> +    # Can only build in the source-tree. A lot of preprocessing magic fails otherwise.
> +    configurePhase = ''

Set `dontUseCmakeBuildDir = true;` may work. (see https://github.com/NixOS/nixpkgs/blob/991eaaa024e5b52d20c676d30d4613a2553e01b7/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L27)
