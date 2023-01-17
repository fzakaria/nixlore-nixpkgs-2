From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Tue, 17 Jan 2023 15:58:04 +0000
Message-ID: <206995.rc1072392168@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071975166@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071975166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1072392168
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

Also the tests aren't really production-ready yet. I haven't gotten to implementing proper testing via ``impureTests`` like in #200757. So, this isn't really relevant at the moment either way.
