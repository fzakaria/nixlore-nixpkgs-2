From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:40:27 +0000
Message-ID: <171959.rc867381991@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.53e27508061e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867381991
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -107,15 +117,24 @@ stdenv.mkDerivation rec {
> [...]
>      autoconf # for vendored jemalloc
>      flatbuffers
> -  ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +  ] ++ lib.optional enableCuda [
> +    addOpenGLRunpath
> +    cudaPackages.autoAddOpenGLRunpathHook
> +  ]
> +  ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;

```suggestion
  ++ lib.optionals stdenv.isDarwin fixDarwinDylibNames;
```

See https://discourse.nixos.org/t/lib-optional-considered-harmful/7081
