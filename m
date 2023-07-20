From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Thu, 20 Jul 2023 05:04:56 +0000
Message-ID: <207101.rc1268937223@nixpkgs.nixlore.dev>
In-Reply-To: <207101.rc1268877484@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev> <207101.rc1268877484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#discussion_r1268937223
X-GitHub-Login: Artturin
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
> +            xargs -r -0 -n1 -P "$NIX_BUILD_CORES" $cmd $stripFlags 2>/dev/null || exit_code=$?

On current master(3ec081d54ebed5f8f308efbc0644f9e65ef297d9) it has the same issue
`extra-utils> stripping (with command  and flags -s) in `

so this issue was just being ignored!
