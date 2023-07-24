From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 14:10:40 +0000
Message-ID: <244648.rc1272321610@nixpkgs.nixlore.dev>
In-Reply-To: <244648.rc1271942966@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.rc1271942966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1272321610
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
> @@ -0,0 +1,55 @@
> [...]
> +  local targetLib="$1"
> +  local libraryPaths="$2"
> +
> +  # Make the shared paths absolute
> +  install_name_tool -id $targetLib $targetLib
> +  # Get all dependent shared libs
> +  libs="$(otool -L $targetLib \
> +          | rg -N '^\s+(?P<lib>.+)\s\(.+\)' -r '$lib' \

`-N` is `--no-line-number`. I'll use long-style options in the future. Is there a check-list for these kinds of style decisions?
