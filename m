From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: parallelise stripping
Date: Wed, 21 Dec 2022 20:27:19 +0000
Message-ID: <207101.rc1054813431@nixpkgs.nixlore.dev>
In-Reply-To: <207101.rc1054750757@nixpkgs.nixlore.dev>
References: <207101@nixpkgs.nixlore.dev> <207101.rc1054750757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207101#discussion_r1054813431
X-GitHub-Login: lheckemann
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

Do you have a concrete case where this would be a problem? I'd say the new semantics, while different, are more correct:
```
       xargs exits with the following status:

              0      if it succeeds
              123    if any invocation of the command exited with status 1-125
              124    if the command exited with status 255
              125    if the command is killed by a signal
              126    if the command cannot be run
              127    if the command is not found
              1      if some other error occurred.

       Exit codes greater than 128 are used by the shell to indicate that a program died due to a fatal signal.
```

particularly if the strip command is not found (124) or segfaults or is targeted by the OOM killer (125).
