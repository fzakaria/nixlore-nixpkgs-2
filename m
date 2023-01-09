From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: don't fail installPhase on missing makefile
Date: Mon, 09 Jan 2023 15:57:43 +0000
Message-ID: <209255.rc1064801681@nixpkgs.nixlore.dev>
In-Reply-To: <209255.rc1064537399@nixpkgs.nixlore.dev>
References: <209255@nixpkgs.nixlore.dev> <209255.rc1064537399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209255#discussion_r1064801681
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1323,6 +1323,15 @@ checkPhase() {
> [...]
> +    if [[ -z "${makeFlags-}" && -z "${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ]]; then
> +        echo "no Makefile or custom installPhase, doing nothing"
> +        runHook postInstall
> +        return
> +    else
> +        foundMakefile=1
> +    fi
> +

```
    if [ -n "$prefix" ]; then
        mkdir -p "$prefix"
    fi
```
will create a empty $prefix($out) so no
