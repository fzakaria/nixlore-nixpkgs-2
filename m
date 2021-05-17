From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Mon, 17 May 2021 16:38:18 +0000
Message-ID: <123323.rc633688577@nixpkgs.nixlore.dev>
In-Reply-To: <123323.patch.b564cfbd9b0c@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.patch.b564cfbd9b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r633688577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
> @@ -0,0 +1,18 @@
> [...]
> +condaUnpackPhase(){
> +    echo "Executing condaUnpackPhase"
> +    runHook preUnpack
> +
> +    # use lbzip2 for parallel decompression (bz2 is slow)
> +    lbzip2 -dc -n $NIX_BUILD_CORES $src | tar --exclude='info' -x
> +
> +#     runHook postUnpack # Calls find...?

```suggestion
    # runHook postUnpack # Calls find...?
```
