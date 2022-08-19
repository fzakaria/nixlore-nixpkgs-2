From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: 7.5.0 -> 8.1.0
Date: Fri, 19 Aug 2022 20:02:39 +0000
Message-ID: <187380.rc950523952@nixpkgs.nixlore.dev>
In-Reply-To: <187380.rc949769394@nixpkgs.nixlore.dev>
References: <187380@nixpkgs.nixlore.dev> <187380.rc949769394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187380#discussion_r950523952
X-GitHub-Login: tobim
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

I don't have one either, but looking at the upstream changes I think it's pretty safe to remove this.
