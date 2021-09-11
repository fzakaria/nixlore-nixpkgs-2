From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix detection under crossSystem
Date: Sat, 11 Sep 2021 10:33:01 +0000
Message-ID: <137351.rc706595722@nixpkgs.nixlore.dev>
In-Reply-To: <137351.patch.b79483d2b72c@nixpkgs.nixlore.dev>
References: <137351@nixpkgs.nixlore.dev> <137351.patch.b79483d2b72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137351#discussion_r706595722
X-GitHub-Login: SuperSandro2000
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

This regex needs a comment.
