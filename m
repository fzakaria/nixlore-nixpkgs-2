From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: don't fail installPhase on missing makefile
Date: Mon, 09 Jan 2023 11:27:28 +0000
Message-ID: <209255.rc1064537399@nixpkgs.nixlore.dev>
In-Reply-To: <209255.patch.314b03125f34@nixpkgs.nixlore.dev>
References: <209255@nixpkgs.nixlore.dev> <209255.patch.314b03125f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209255#discussion_r1064537399
X-GitHub-Login: ghost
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

Shouldn't this be moved after the three-line `if..mkdir..fi` "paragraph" that follows it?

Otherwise that "paragraph" is skipped when there is no `Makefile`.  I believe the intent is simply to skip the `make install`, right?
