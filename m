From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Tue, 10 Aug 2021 13:05:01 +0000
Message-ID: <133258.rc685996977@nixpkgs.nixlore.dev>
In-Reply-To: <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r685996977
X-GitHub-Login: sheepforce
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

Is there another (better) way to force cmake to do a build in the source tree?
