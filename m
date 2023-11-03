From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] halide: 15.0.1 -> 16.0.0
Date: Fri, 03 Nov 2023 19:44:56 +0000
Message-ID: <250545.rc1382135774@nixpkgs.nixlore.dev>
In-Reply-To: <250545.patch.da893e4d1786@nixpkgs.nixlore.dev>
References: <250545@nixpkgs.nixlore.dev> <250545.patch.da893e4d1786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250545#discussion_r1382135774
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -18,25 +18,62 @@ assert blas.implementation == "openblas" && lapack.implementation == "openblas";
> [...]
> +  # parallelism for remote builders
> +  ctestArgs = "--output-on-failure -E 'mullapudi2016_fibonacci'";
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest ${ctestArgs}
> +    runHook postCheck
> +  '';
> +

Instead of doing this manually, would the following work? Untested:
```suggestion
  # Note: disable mullapudi2016_fibonacci because it requires too much
  # parallelism for remote builders
  checkFlags = [
    "ARGS=-Emullapudi2016_fibonacci"
  ];
```
