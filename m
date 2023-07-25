From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Tue, 25 Jul 2023 11:17:02 +0000
Message-ID: <244648.rc1273381615@nixpkgs.nixlore.dev>
In-Reply-To: <244648.rc1271942966@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.rc1271942966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1273381615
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

I know what it does, checked the man page. It's just that we're not running it from an interactive shell in a terminal so Ripgrep wouldn't include line numbers. The fewer options you need to mentally parse the easier it is to see what a command's doing.

Don't think there is, consider it my personal preference. If you'd used short options everywhere I wouldn't have mentioned it but you mixed the two. Consistency means you'd only have to look up an option once. The preference for long options is just because these will more frequently be read by someone trying to understand this code than written, since it's a script.
