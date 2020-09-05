From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blis: init at 0.7.0
Date: Sat, 05 Sep 2020 06:33:00 +0000
Message-ID: <97137.rc483918199@nixpkgs.nixlore.dev>
In-Reply-To: <97137.rc483836115@nixpkgs.nixlore.dev>
References: <97137@nixpkgs.nixlore.dev> <97137.rc483836115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97137#discussion_r483918199
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/blis/default.nix b/pkgs/development/libraries/science/math/blis/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  configureFlags = [
> +    "--enable-cblas"
> +    "--blas-int-size=${blasIntSize}"
> +  ] ++ stdenv.lib.optionals withOpenMP [ "--enable-threading=openmp" ]
> +    ++ [ withArchitecture ];

That's correct. The target architecture is a mandatory argument, not an `--` option.
