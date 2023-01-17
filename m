From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 09:49:08 +0000
Message-ID: <206995.rc1071987532@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071975166@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071975166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071987532
X-GitHub-Login: Madouura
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

Forgive me, but this is a bit vague.
Are you saying we should just set platforms to linux?
AFAIK this should already be covered under ``hip``.
See: https://github.com/NixOS/nixpkgs/blob/b974cf6522a8a94228a6019a12a4aa2fce239d62/pkgs/development/compilers/hip/default.nix
