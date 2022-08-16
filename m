From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Tue, 16 Aug 2022 02:01:51 +0000
Message-ID: <186878.rc946272791@nixpkgs.nixlore.dev>
In-Reply-To: <186878.patch.e3b315699534@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.patch.e3b315699534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r946272791
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
> @@ -9,19 +9,23 @@ stdenv.mkDerivation rec {
> [...]
>        url = "https://sources.debian.org/data/main/liba/libamplsolver/0~20190702-2/debian/patches/fix-makefile-shared-lib.patch";
>        sha256 = "sha256-96qwj3fLugzbsfxguKMce13cUo7XGC4VUE7xKcJs42Y=";
>      })
>    ];
>  
> +  patchesDarwin = [ ./libamplsolver-darwin.patch ];
> +
> +  patches = if stdenv.isLinux then patchesLinux else patchesDarwin;

I think we should avoid `patchesLinux` and `patchesDarwin` in favour of inlining the values.
