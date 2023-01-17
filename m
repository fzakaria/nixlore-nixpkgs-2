From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 09:38:06 +0000
Message-ID: <206995.rc1071975166@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.6e5020704269@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.6e5020704269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071975166
X-GitHub-Login: FRidh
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

replacing with `.so` helps with `stdenv.hostPlatform.extensions.sharedLibrary`  building on other platforms. If it's only supported on Linux then platforms should be set.
