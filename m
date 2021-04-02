From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: 0.17.0 -> 1.0.2
Date: Fri, 02 Apr 2021 13:24:48 +0000
Message-ID: <118303.rc606235752@nixpkgs.nixlore.dev>
In-Reply-To: <118303.rc606169028@nixpkgs.nixlore.dev>
References: <118303@nixpkgs.nixlore.dev> <118303.rc606169028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118303#discussion_r606235752
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -8,25 +8,25 @@
> [...]
>    nativeBuildInputs = [ cmake pkg-config ];
>  
>    # Since wasmer 0.17 no backends are enabled by default. Backends are now detected
>    # using the [makefile](https://github.com/wasmerio/wasmer/blob/master/Makefile).
>    # Enabling cranelift as this used to be the old default. At least one backend is
>    # needed for the run subcommand to work.
> -  cargoBuildFlags = [ "--features" "backend-cranelift" ];
> +  # cargoBuildFlags = [ "--features" "backend-cranelift" ];

`cargoBuildFlags = [ "--features" "backend-cranelift" ];` unfortunately fails with:

```
error: Package `wasmer-workspace v1.0.2 (/private/tmp/nix-build-wasmer-1.0.2.drv-0/source)` does not have the feature `backend-cranelift`
```

It appears back-ends are enabled by default; the documentation says to simply run `make build-wasmer`: https://docs.wasmer.io/ecosystem/wasmer/building-from-source.

The Makefile enables cranelift by default [here](https://github.com/wasmerio/wasmer/blob/9e0122e1f7bdb6fedf5fc17cc9a3a0fda30031a0/Makefile#L115).

This build can also be successfully run with `cargoBuildFlags = [ "--all-features" ];`, which may be the better approach?
