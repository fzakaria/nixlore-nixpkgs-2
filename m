From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hal-hardware-analyzer: 3.3.0 -> 4.2.0
Date: Thu, 24 Aug 2023 15:00:23 +0000
Message-ID: <251048.rc1304471971@nixpkgs.nixlore.dev>
In-Reply-To: <251048.rc1303929647@nixpkgs.nixlore.dev>
References: <251048@nixpkgs.nixlore.dev> <251048.rc1303929647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251048#discussion_r1304471971
X-GitHub-Login: szhorvat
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

FYI igraph 0.10 no longer depends on CXSparse. igraph 0.9 still does.
