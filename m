From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Wed, 21 Dec 2022 14:28:58 +0000
Message-ID: <207101.rc1054450810@nixpkgs.nixlore.dev>
In-Reply-To: <207101.rc1054421979@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev> <207101.rc1054421979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#discussion_r1054450810
X-GitHub-Login: grahamc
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

I wonder even if we care about the exit code at all: do we care if all the files failed to strip? The old behavior did not:

```
$ find . -exec false \;; echo $?
0
```

I think we can `|| true` this.
