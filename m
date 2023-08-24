From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.3.0 -> 4.2.0
Date: Thu, 24 Aug 2023 14:59:50 +0000
Message-ID: <251048.rc1304471252@nixpkgs.nixlore.dev>
In-Reply-To: <251048.rc1303926775@nixpkgs.nixlore.dev>
References: <251048@nixpkgs.nixlore.dev> <251048.rc1303926775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251048#discussion_r1304471252
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
> @@ -1,90 +1,100 @@
> [...]
> +      })
> +    ];
> +    postPatch = prev.postPatch + lib.optionalString stdenv.isAarch64 ''
>        # https://github.com/igraph/igraph/issues/1694
>        substituteInPlace tests/CMakeLists.txt \
>          --replace "igraph_scg_grouping3" "" \
>          --replace "igraph_scg_semiprojectors2" ""
>      '';

No, it is not. 

But I thought `hal` was not prepared for igraph 0.10 yet, see https://github.com/emsec/hal/pull/487
