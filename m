From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstable-updater.nix now understands a branch argument
Date: Thu, 17 Jun 2021 00:35:18 +0000
Message-ID: <119610.rc653143708@nixpkgs.nixlore.dev>
In-Reply-To: <119610.rc653118242@nixpkgs.nixlore.dev>
References: <119610@nixpkgs.nixlore.dev> <119610.rc653118242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119610#discussion_r653143708
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -25,7 +27,9 @@ let
>  
>      # Get info about HEAD from a shallow git clone
>      tmpdir="$(${coreutils}/bin/mktemp -d)"
> -    ${git}/bin/git clone --bare --depth=1 "$url" "$tmpdir"
> +    ${git}/bin/git clone --bare --depth=1 --single-branch \

`--depth` implies it (in my current git at v2.31.1):

> Create a shallow clone with a history truncated to the specified number of commits. Implies --single-branch unless --no-single-branch is given to fetch the histories near the tips of all branches.

but i'll just drop it.
