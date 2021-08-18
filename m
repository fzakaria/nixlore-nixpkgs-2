From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 18 Aug 2021 12:39:45 +0000
Message-ID: <132490.rc691196800@nixpkgs.nixlore.dev>
In-Reply-To: <132490.rc691148031@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev> <132490.rc691148031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#discussion_r691196800
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -120,15 +120,15 @@ exitHandler() {
>      exitCode="$?"
>      set +e
>  
> -    if [ -n "${showBuildStats:-}" ]; then
> -        times > "$NIX_BUILD_TOP/.times"
> -        local -a times=($(cat "$NIX_BUILD_TOP/.times"))
> +    if [[ -n "${showBuildStats:-}" ]]; then

This was more around trying to have a single way to do conditionals.
As I understand it, you never loose by using `[[` instead of `[` and there are less pitfalls.
I do understand that it might be controversial. If you prefer `[`, I'm happy to try to avoid that change where unecessary in future PRs.
