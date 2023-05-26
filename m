From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Fri, 26 May 2023 20:00:39 +0000
Message-ID: <234070.rc1207279370@nixpkgs.nixlore.dev>
In-Reply-To: <234070.rc1207246685@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.rc1207246685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1207279370
X-GitHub-Login: infinisil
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

I think this code here is fairly neat, because it concisely implements checking stdout when the exit code was 0, but stderr when it was non-0, without conflating the two. And this works in all the cases in this file, there's never a need to check stderr for exit code 0 or the other way around.

I can't quite see how `expectStderr` would work here.
