From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Mon, 17 May 2021 17:01:40 +0000
Message-ID: <123323.rc633704781@nixpkgs.nixlore.dev>
In-Reply-To: <123323.rc633688577@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.rc633688577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r633704781
X-GitHub-Login: DavHau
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

I copied this line from another python hook. I'd really like to get rid of this completely. I think we should not disable postUnpack but instead fix the problem it is causing. But If I fix this here, it will cause a mass rebuild, so I better keep this for another PR. Though, I will fix the indentation as you proposed.
