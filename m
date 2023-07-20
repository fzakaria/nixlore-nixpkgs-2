From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup-hooks/strip: print strip stderr if command fails
Date: Thu, 20 Jul 2023 15:47:39 +0000
Message-ID: <244400.rc1269659141@nixpkgs.nixlore.dev>
In-Reply-To: <244400.rc1268679782@nixpkgs.nixlore.dev>
References: <244400@nixpkgs.nixlore.dev> <244400.rc1268679782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244400#discussion_r1269659141
X-GitHub-Login: bjornfor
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

> this is easiest to do through a file
> 
> mktemp needs six X because busybox only accepts exactly six X

Please capitalize and punctuate commit messages.
