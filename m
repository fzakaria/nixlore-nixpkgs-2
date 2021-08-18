From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 18 Aug 2021 13:01:58 +0000
Message-ID: <132490.rc691214861@nixpkgs.nixlore.dev>
In-Reply-To: <132490.rc691148447@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev> <132490.rc691148447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#discussion_r691214861
X-GitHub-Login: 7c6f434c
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

I have no strong opinion on keeping the file, but in case of debugging functionality I would indeed err on the side of giving more ways to find data.
