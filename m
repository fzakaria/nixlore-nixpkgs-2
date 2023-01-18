From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Wed, 18 Jan 2023 07:22:43 +0000
Message-ID: <206995.rc1073171022@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071975166@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071975166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1073171022
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
> @@ -16,94 +18,140 @@
> [...]
> +      "-DBUILD_CLIENTS_RIDER=ON"
> +      "-DBUILD_CLIENTS_SAMPLES=ON"
> +    ];
> +
> +    postInstall = lib.optionalString buildTests ''
> +      mkdir -p $test/{bin,lib/fftw}
> +      cp -a $out/bin/* $test/bin
> +      ln -s ${fftw}/lib/libfftw*.so $test/lib/fftw

If this is linux-only, hardcoding .so extension is ok, otherwise use the variable which will give the right one for the different platforms.

And platforms should be set for all packages preferably.
