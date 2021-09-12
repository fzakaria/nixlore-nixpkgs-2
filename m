From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix detection under crossSystem
Date: Sun, 12 Sep 2021 00:17:48 +0000
Message-ID: <137351.rc706710970@nixpkgs.nixlore.dev>
In-Reply-To: <137351.rc706595722@nixpkgs.nixlore.dev>
References: <137351@nixpkgs.nixlore.dev> <137351.rc706595722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137351#discussion_r706710970
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -54,14 +54,15 @@ declare -gi depCacheInitialised=0
>  declare -gi doneRecursiveSearch=0
>  declare -g foundDependency
>  
> -getDepsFromSo() {
> -    ldd "$1" 2> /dev/null | sed -n -e 's/[^=]*=> *\(.\+\) \+([^)]*)$/\1/p'
> +getDepsFromElfBinary() {
> +    $READELF -d "$1" 2> /dev/null | \
> +        sed -n -e 's/^[\t ]*0x[0-9a-f]\{1,\}[\t ]\{1,\}(NEEDED)[\t ]\{1,\}Shared library: \[\([^]]\{1,\}\)\]/\1/p'

I switched this function to just use `patchelf --print-needed` instead which gives exactly the same output.
