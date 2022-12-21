From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Wed, 21 Dec 2022 19:16:37 +0000
Message-ID: <207101.rc1054750757@nixpkgs.nixlore.dev>
In-Reply-To: <207101.patch.70945eb79bae@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev> <207101.patch.70945eb79bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#discussion_r1054750757
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -61,8 +61,15 @@ stripDirs() {
> [...]
> +        # xargs exits with status code 123 if some but not all of the
> +        # processes fail. We don't care if some of the files couldn't
> +        # be stripped, so ignore specifically this code.
> +
>          # Do not strip lib/debug. This is a directory used by setup-hooks/separate-debug-info.sh.
> -        find $paths -type f -a '!' -wholename "$prefix/lib/debug/*" -exec $cmd $stripFlags '{}' \; 2>/dev/null
> +        find $paths -type f -a '!' -path "$prefix/lib/debug/*" -print0 |
> +            xargs -r -0 -n1 -P "$NIX_BUILD_CORES" $cmd $stripFlags || [[ $? = 123 ]]

Since the old code never exited non-zero, I don't think we want to introduce this behavior now.
