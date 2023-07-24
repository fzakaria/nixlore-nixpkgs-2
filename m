From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 08:48:12 +0000
Message-ID: <244648.rc1271942966@nixpkgs.nixlore.dev>
In-Reply-To: <244648.patch.96636058993a@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.patch.96636058993a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1271942966
X-GitHub-Login: toonn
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

Are you sure `-N` is even necessary? And let's be consistent about using long-style options. Makes things easier to read.
