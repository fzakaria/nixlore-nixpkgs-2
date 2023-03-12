From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: enable optimizations unconditionally and build with mtune=generic
Date: Sun, 12 Mar 2023 21:49:04 +0000
Message-ID: <220838.rc1133328276@nixpkgs.nixlore.dev>
In-Reply-To: <220838.rc1133267946@nixpkgs.nixlore.dev>
References: <220838@nixpkgs.nixlore.dev> <220838.rc1133267946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220838#discussion_r1133328276
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -40,22 +37,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "--enable-openmp"
> +  ]
> +
> +  ++ lib.optional (precision != "double") "--enable-${precision}"
> +  # all x86_64 have sse2
> +  # however, not all float sizes fit
> +  ++ lib.optional (stdenv.isx86_64 && (precision == "single"))
> +    "--enable-sse"

From my understanding, when fftw is configured with --enable-sse2 it uses sse2 specific code paths.
When it isn't, it uses generic code paths that are built with sse2 instructions but have lower performance.
And in general, SIMD extensions have stricter requirements due to [alignment](https://www.fftw.org/fftw3_doc/SIMD-alignment-and-fftw_005fmalloc.html), so there is definitely a difference.
