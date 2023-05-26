From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Fri, 26 May 2023 19:32:16 +0000
Message-ID: <234070.rc1207246685@nixpkgs.nixlore.dev>
In-Reply-To: <234070.patch.de0c11241f8a@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.patch.de0c11241f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1207246685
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

Not happy about conflating the out and err output. I think having two implementations should be cleaner.

Also `!` is not great. In Nix we have [`expectStderr`](https://github.com/NixOS/nix/blob/940e9eb8dd6deacb2e41aca91d65bd0e616011d6/tests/common/vars-and-functions.sh.in#L204-L216) for the use case of checking error messages. It checks the exit code explicitly and redirects stderr for you.
