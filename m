From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.3.0 -> 4.2.0
Date: Thu, 24 Aug 2023 07:39:34 +0000
Message-ID: <251048.rc1303929647@nixpkgs.nixlore.dev>
In-Reply-To: <251048.patch.d189406ad2c7@nixpkgs.nixlore.dev>
References: <251048@nixpkgs.nixlore.dev> <251048.patch.d189406ad2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251048#discussion_r1303929647
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix b/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix
> @@ -1,90 +1,100 @@
> [...]
>        substituteInPlace tests/CMakeLists.txt \
>          --replace "igraph_scg_grouping3" "" \
>          --replace "igraph_scg_semiprojectors2" ""
>      '';
> -    buildInputs = old.buildInputs ++ [ suitesparse ];
> -    cmakeFlags = old.cmakeFlags ++ [ "-DIGRAPH_USE_INTERNAL_CXSPARSE=OFF" ];
> +    buildInputs = prev.buildInputs ++ [ suitesparse ];
> +    cmakeFlags = prev.cmakeFlags ++ [ "-DIGRAPH_USE_INTERNAL_CXSPARSE=OFF" ];

These features are specific to HAL? I also wonder whether they should be part of the main expression.
