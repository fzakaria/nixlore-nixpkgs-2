From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 18 Aug 2021 12:58:39 +0000
Message-ID: <132490.rc691212060@nixpkgs.nixlore.dev>
In-Reply-To: <132490.rc691148031@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev> <132490.rc691148031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#discussion_r691212060
X-GitHub-Login: 7c6f434c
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

I doubt there is a coherent style guidance on that… this change was just a part of a kind of unrelated (except for adjacency) commit.

(I myself probably lean towards «POSIX except where extension make things much simpler», but I do not change `stdenv` much)
