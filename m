From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: don't enable LTO on darwin
Date: Fri, 07 May 2021 19:41:52 +0000
Message-ID: <122058.rc628465601@nixpkgs.nixlore.dev>
In-Reply-To: <122058.patch.cbe9ec6694cd@nixpkgs.nixlore.dev>
References: <122058@nixpkgs.nixlore.dev> <122058.patch.cbe9ec6694cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122058#discussion_r628465601
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/igraph/default.nix b/pkgs/development/libraries/igraph/default.nix
> @@ -77,16 +77,19 @@ stdenv.mkDerivation rec {
> [...]
> -  preCheck = ''
> -    # needed to find libigraph.so
> +  # needed to find libigraph, and liblas on darwin
> +  preCheck = if stdenv.isDarwin then ''
> +    export DYLD_LIBRARY_PATH="${lib.makeLibraryPath [ blas ]}:$PWD/src"
> +  '' else ''
>      export LD_LIBRARY_PATH="$PWD/src"
> +

```suggestion
```
