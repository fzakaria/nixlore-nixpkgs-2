From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez-racket: init at 2021-12-11
Date: Tue, 16 Nov 2021 17:54:02 +0000
Message-ID: <131833.rc750526912@nixpkgs.nixlore.dev>
In-Reply-To: <131833.patch.d3f1b7d32d61@nixpkgs.nixlore.dev>
References: <131833@nixpkgs.nixlore.dev> <131833.patch.d3f1b7d32d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131833#discussion_r750526912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chez-racket/default.nix b/pkgs/development/compilers/chez-racket/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # about.
> +  #
> +  # NB: Cross-compilation won't work if we're using `make auto.bootquick`,
> +  # since that targets the build platform.
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure --pb
> +    make auto.bootquick

```suggestion
    make auto.bootquick -J$NIX_BUILD_CORES
```
