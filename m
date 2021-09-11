From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix detection under crossSystem
Date: Sat, 11 Sep 2021 09:27:36 +0000
Message-ID: <137351.rc706588877@nixpkgs.nixlore.dev>
In-Reply-To: <137351.rc706577707@nixpkgs.nixlore.dev>
References: <137351@nixpkgs.nixlore.dev> <137351.rc706577707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137351#discussion_r706588877
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -54,14 +54,15 @@ declare -gi depCacheInitialised=0
> [...]
> +        sed -n -e 's/^[\t ]*0x[0-9a-f]\{1,\}[\t ]\{1,\}(NEEDED)[\t ]\{1,\}Shared library: \[\([^]]\{1,\}\)\]/\1/p'
>  }
>  
>  populateCacheWithRecursiveDeps() {
>      local so found foundso
>      for so in "${autoPatchelfCachedDeps[@]}"; do
> -        for found in $(getDepsFromSo "$so"); do
> +        for found in $(getDepsFromElfBinary "$so"); do

according to `man ldd` ldd prints all recursive dependencies of the executable while readelf/objdump only print direct dependencies, so that looks like a regression.
