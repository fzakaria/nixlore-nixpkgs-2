From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Tue, 03 Jan 2023 12:51:59 +0000
Message-ID: <207101.rc1060557300@nixpkgs.nixlore.dev>
In-Reply-To: <207101.rc1054750757@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev> <207101.rc1054750757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#discussion_r1060557300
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

Yep, I agree :)
