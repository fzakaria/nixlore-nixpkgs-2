From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:37:01 +0000
Message-ID: <132856.rc683984025@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683984025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/setup-hook-3.0.sh b/pkgs/development/interpreters/guile/setup-hook-3.0.sh
> @@ -0,0 +1,23 @@
> [...]
> +
> +    if test -d "$1/lib/guile/3.0/ccache"
> +    then
> +        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/lib/guile/3.0/ccache"
> +    fi
> +
> +    if test -d "$1/lib/guile/3.0/site-ccache"
> +    then

```suggestion
    if [ -d "$1/share/guile/site/3.0" ]; then
        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH-}${GUILE_LOAD_PATH:+:}$1/share/guile/site/3.0"
        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site/3.0"
    elif [ -d "$1/share/guile/site" ]; then
        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH-}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
    fi

    if [ -d "$1/lib/guile/3.0/ccache" ]; then
        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/lib/guile/3.0/ccache"
    fi

    if [ -d "$1/lib/guile/3.0/site-ccache" ]; then
```
