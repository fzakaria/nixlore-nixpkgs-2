From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: fix detection under crossSystem
Date: Sat, 11 Sep 2021 07:37:13 +0000
Message-ID: <137351.rc706577707@nixpkgs.nixlore.dev>
In-Reply-To: <137351.patch.b79483d2b72c@nixpkgs.nixlore.dev>
References: <137351@nixpkgs.nixlore.dev> <137351.patch.b79483d2b72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137351#discussion_r706577707
X-GitHub-Login: impl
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

I don't think this change is doing the right thing because the library path isn't evaluated yet. I'll take another pass at this.
