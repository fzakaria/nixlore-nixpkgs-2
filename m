From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.3.0 -> 4.2.0
Date: Fri, 25 Aug 2023 08:41:19 +0000
Message-ID: <251048.rc1305374125@nixpkgs.nixlore.dev>
In-Reply-To: <251048.rc1303926775@nixpkgs.nixlore.dev>
References: <251048@nixpkgs.nixlore.dev> <251048.rc1303926775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251048#discussion_r1305374125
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

Same here @risicle , it'd be nice to be track down those upstream issues via a comment link in our expression.
