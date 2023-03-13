From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: enable optimizations unconditionally and build with mtune=generic
Date: Mon, 13 Mar 2023 08:06:16 +0000
Message-ID: <220838.rc1133559806@nixpkgs.nixlore.dev>
In-Reply-To: <220838.rc1133267946@nixpkgs.nixlore.dev>
References: <220838@nixpkgs.nixlore.dev> <220838.rc1133267946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220838#discussion_r1133559806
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

> I meant the `--enable-sse` part conditioned on `isx86_64`.

I have removed it
