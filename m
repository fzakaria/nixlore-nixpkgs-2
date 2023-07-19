From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup-hooks/strip: print strip stderr if command fails
Date: Wed, 19 Jul 2023 21:24:39 +0000
Message-ID: <244400.rc1268679782@nixpkgs.nixlore.dev>
In-Reply-To: <244400.patch.f46c8c1bcd98@nixpkgs.nixlore.dev>
References: <244400@nixpkgs.nixlore.dev> <244400.patch.f46c8c1bcd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244400#discussion_r1268679782
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -61,13 +61,17 @@ stripDirs() {
> [...]
>          find $paths -type f -a '!' -path "$prefix/lib/debug/*" -print0 |
> -            xargs -r -0 -n1 -P "$NIX_BUILD_CORES" $cmd $stripFlags 2>/dev/null || exit_code=$?
> +            xargs -r -0 -n1 -P "$NIX_BUILD_CORES" $cmd $stripFlags 2>"$striperr" || exit_code=$?
>          # xargs exits with status code 123 if some but not all of the
>          # processes fail. We don't care if some of the files couldn't
>          # be stripped, so ignore specifically this code.
> -        [[ "$exit_code" = 123 || -z "$exit_code" ]]
> +        [[ "$exit_code" = 123 || -z "$exit_code" ]] || (cat "$striperr" && exit 1)

You probaby want unconditional fail: `(cat "$striperr"; exit 1)`. Otherwise if `cat` succeeds (and it usually does you won't get to `exit 1`). At least it does not fail for me in `extra-utils`.
