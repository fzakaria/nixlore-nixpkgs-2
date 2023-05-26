From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Fri, 26 May 2023 20:24:58 +0000
Message-ID: <234070.rc1207306393@nixpkgs.nixlore.dev>
In-Reply-To: <234070.rc1207246685@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.rc1207246685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1207306393
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/filesystem.sh b/lib/tests/filesystem.sh
> @@ -38,11 +38,15 @@ mkfifo fifo
> [...]
> +    stderr=$(mktemp)
> +    if ! result=$(nix-instantiate --eval --strict --json 2>"$stderr" \
>          -E '{ path }: let lib = import <nixpkgs/lib>; in lib.filesystem.pathType path' \
> -        --argstr path "$path")
> -    if [[ "$actualPathType" != "$expectedPathType" ]]; then
> -        die "lib.filesystem.pathType \"$path\" == $actualPathType, but $expectedPathType was expected"
> +        --argstr path "$path"); then
> +        result=$(<"$stderr")

The caller would have to be explicit about expecting a failure, which is good. This could be done by having two functions (eg `expectValue` vs `expectFailure`) or an argument for the expected exit code. `expectFailure` should probably have that as a parameter anyway; might as well use `0` to represent the `expectValue` case.
To be fair conflating errors and values is unlikely to lead to actual problems, but code that's explicit about its single intent is easier to understand. I also think most people would expect failures to be tested differently compared to "return values", so this clever solution is a bit surprising.
