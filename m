From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: enable optimizations unconditionally and build with mtune=generic
Date: Sun, 12 Mar 2023 20:08:21 +0000
Message-ID: <220838.rc1133315295@nixpkgs.nixlore.dev>
In-Reply-To: <220838.patch.23f23a89b325@nixpkgs.nixlore.dev>
References: <220838@nixpkgs.nixlore.dev> <220838.patch.23f23a89b325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220838#discussion_r1133315295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -40,22 +36,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  ++ lib.optional (precision != "double") "--enable-${precision}"
> +  # all x86_64 have sse2
> +  # however, not all float sizes fit
> +  ++ lib.optional (stdenv.isx86_64 && (precision == "single"))
> +    "--enable-sse"
> +  ++ lib.optional (stdenv.isx86_64 && (precision == "single" || precision == "double"))
> +    "--enable-sse2 --enable-avx --enable-avx2 --enable-avx512 --enable-avx128-fma"

This needs a comment with the short version you added in the description
