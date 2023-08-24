From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.3.0 -> 4.2.0
Date: Thu, 24 Aug 2023 07:36:51 +0000
Message-ID: <251048.rc1303926775@nixpkgs.nixlore.dev>
In-Reply-To: <251048.patch.d189406ad2c7@nixpkgs.nixlore.dev>
References: <251048@nixpkgs.nixlore.dev> <251048.patch.d189406ad2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251048#discussion_r1303926775
X-GitHub-Login: doronbehar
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

Is this `postPatch` relevant also for igraph 0.10.6?
