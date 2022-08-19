From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: 7.5.0 -> 8.1.0
Date: Fri, 19 Aug 2022 03:29:36 +0000
Message-ID: <187380.rc949769394@nixpkgs.nixlore.dev>
In-Reply-To: <187380.patch.1c86d5c8a2e4@nixpkgs.nixlore.dev>
References: <187380@nixpkgs.nixlore.dev> <187380.patch.1c86d5c8a2e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187380#discussion_r949769394
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -1,35 +1,13 @@
> [...]
> -    # Upstream PR with a better fix: https://github.com/xtensor-stack/xsimd/pull/463
> -    postFetch = ''
> -      mkdir $out
> -      tar -xf $downloadedFile --directory=$out --strip-components=1
> -      substituteInPlace $out/include/xsimd/types/xsimd_scalar.hpp \
> -        --replace 'defined(__APPLE__)' 0 \
> -        --replace 'defined(_GNU_SOURCE)' 0
> -    '';

The linked PR has been fixed and I don't see `defined(__APPLE__)` or `defined(_GNU_SOURCE)` in the new version of xsimd source code, so I guess this can be removed now? I don't have a apple machine to test it
