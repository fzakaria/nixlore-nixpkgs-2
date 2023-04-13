From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hh-suite: init at 3.3.0
Date: Thu, 13 Apr 2023 22:35:37 +0000
Message-ID: <222660.rc1166090451@nixpkgs.nixlore.dev>
In-Reply-To: <222660.patch.a272606614d7@nixpkgs.nixlore.dev>
References: <222660@nixpkgs.nixlore.dev> <222660.patch.a272606614d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222660#discussion_r1166090451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/hh-suite/default.nix b/pkgs/applications/science/biology/hh-suite/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cmakeFlags =
> +    [ "-DHAVE_SSE2=1" ]
> +    ++ lib.optional enableAvx2 "-DHAVE_AVX2=1"
> +    ++ lib.optional enableSse4_1 "-DHAVE_SSE4_1=1";
> +
> +  buildInputs =
> +    lib.optional stdenv.cc.isClang openmp
> +    ++ lib.optional enableMpi mpi;

```suggestion

  cmakeFlags = [ "-DHAVE_SSE2=1" ]
    ++ lib.optional stdenv.hostPlatform.avx2Support "-DHAVE_AVX2=1"
    ++ lib.optional stdenv.hostPlatform.sse4_1Support "-DHAVE_SSE4_1=1";

  buildInputs = lib.optional stdenv.cc.isClang openmp
    ++ lib.optional enableMpi mpi;
```
