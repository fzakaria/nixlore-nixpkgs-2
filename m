From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digitemp: init at 3.7.2
Date: Mon, 22 Mar 2021 02:43:42 +0000
Message-ID: <117151.rc598393015@nixpkgs.nixlore.dev>
In-Reply-To: <117151.patch.0806919713a6@nixpkgs.nixlore.dev>
References: <117151@nixpkgs.nixlore.dev> <117151.patch.0806919713a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117151#discussion_r598393015
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/digitemp/default.nix b/pkgs/tools/misc/digitemp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ gnumake ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make clean
> +    make -j$NIX_BUILD_CORES LOCK=no ds9097 ds9097u

Set `enableParallelBuilding = true;` to use multiple cores.
