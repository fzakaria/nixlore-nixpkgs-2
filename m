From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 18 Aug 2021 12:43:42 +0000
Message-ID: <132490.rc691199877@nixpkgs.nixlore.dev>
In-Reply-To: <132490.rc691148447@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev> <132490.rc691148447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#discussion_r691199877
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -120,15 +120,15 @@ exitHandler() {
> [...]
>      set +e
> 
> -    if [ -n "${showBuildStats:-}" ]; then
> -        times > "$NIX_BUILD_TOP/.times"
> -        local -a times=($(cat "$NIX_BUILD_TOP/.times"))
> +    if [[ -n "${showBuildStats:-}" ]]; then
> +        local -a buildTimesArray
> +        IFS=" " read -r -a buildTimesArray < "$NIX_BUILD_TOP/.times"

I did make a mistake here.
I was originally thinking about combining those steps to not create the file anymore. (I wanted to put the the times command directly as an input). Now that i think about it though, it might not be good to get rid of that file.
My original thought was that since it's echoed, perhaps it's not needed to keep a record.
I'll add it back just in case it is used actually.
