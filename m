From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Fri, 26 May 2023 20:29:25 +0000
Message-ID: <234070.rc1207310783@nixpkgs.nixlore.dev>
In-Reply-To: <234070.rc1207251253@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.rc1207251253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1207310783
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
> @@ -25,12 +25,9 @@ cd "$work"
> [...]
> -# nix-instantiate doesn't write out the source, only computing the hash, so
> -# this uses the experimental nix command instead.
> -
> -dir="$(nix eval --impure --raw --expr '(with import <nixpkgs/lib>; "${
> +dir="$(nix-instantiate --eval --strict --read-write-mode --json --expr '(with import <nixpkgs/lib>; "${
>    cleanSource ./.
> -}")')"
> +}")' | cut -d \" -f 2)"

sgtm. I think I've done that before and while it's not entirely "correctly typed",  it seems to work quite well.
