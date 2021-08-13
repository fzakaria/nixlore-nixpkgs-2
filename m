From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Fri, 13 Aug 2021 12:02:19 +0000
Message-ID: <133258.rc688460405@nixpkgs.nixlore.dev>
In-Reply-To: <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.patch.2fef603ef397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r688460405
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -1,76 +1,103 @@
> [...]
> +        else "-DLIBINT2_REALTYPE=libint2::simd::VectorSSEDouble"
> +      )
> +    ];
> +
> +    # Can only build in the source-tree. A lot of preprocessing magic fails otherwise.
> +    dontUseCmakeBuildDir = true;
> +
> +    enableParallelBuilding = true;

I think this is the default already for `cmake`
```suggestion
```
