From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Mon, 10 Jul 2023 10:21:28 +0000
Message-ID: <207101.rc1258037863@nixpkgs.nixlore.dev>
In-Reply-To: <207101.rc1257563375@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev> <207101.rc1257563375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#discussion_r1258037863
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -62,7 +62,12 @@ stripDirs() {
>      if [ -n "${paths}" ]; then
>          echo "stripping (with command $cmd and flags $stripFlags) in $paths"
>          # Do not strip lib/debug. This is a directory used by setup-hooks/separate-debug-info.sh.
> -        find $paths -type f -a '!' -wholename "$prefix/lib/debug/*" -exec $cmd $stripFlags '{}' \; 2>/dev/null
> +        find $paths -type f -a '!' -path "$prefix/lib/debug/*" -print0 |
> +            xargs -r -0 -n1 -P "$NIX_BUILD_CORES" $cmd $stripFlags || exit_code=$?

Good shout. It would be nice not to swallow errors, but I don't see an obvious way to do that so I'll put it back.
