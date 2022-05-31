From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 31 May 2022 22:57:31 +0000
Message-ID: <175649.rc886191163@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r886191163
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -174,6 +186,52 @@ addToSearchPath() {
> [...]
> +    local varName="$1"; shift
> +    if [ -n "$__structuredAttrs" ]; then
> +        # e.g., buildFlags=( "$@" ${buildFlags+"${buildFlags[@]}"} )
> +        eval $varName'=( "$@" ${'$varName'+"${'$varName'[@]}"} )'
> +    else
> +        # e.g., buildFlags="$* $buildFlags"
> +        eval $varName'="$* ${'$varName'-}"'
> +    fi

The `eval` can be avoided using a [nameref](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameters.html) (`local -n` in Bash ≥ 4.3).

```bash
    local -n nameref="$1"; shift
    if [ -n "$__structuredAttrs" ]; then
        nameref=( "$@" ${nameref+"${nameref[@]}"} )
    else
        nameref="$* ${nameref-}"
    fi
```
