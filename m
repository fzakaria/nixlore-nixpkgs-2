From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separate-debug-info.sh: succeed when output only contains static libs
Date: Mon, 06 Mar 2023 19:16:50 +0000
Message-ID: <219683.rc1126917356@nixpkgs.nixlore.dev>
In-Reply-To: <219683.patch.94c7bf576a44@nixpkgs.nixlore.dev>
References: <219683@nixpkgs.nixlore.dev> <219683.patch.94c7bf576a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219683#discussion_r1126917356
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -16,7 +16,15 @@ _separateDebugInfo() {
> [...]
> -        if ! isELF "$i"; then continue; fi
> +        if ! isELF "$i"; then
> +            if isStaticLib "$i"; then
> +                # ensure the build does not fail because only static libs
> +                # were produced so $debug was not created
> +                # https://github.com/NixOS/nixpkgs/issues/219466
> +                mkdir -p "$dst";
> +            fi

Instead of doing introspection I suggest unconditionally doing `mkdir -p "$dst"` right before this `while` loop (minor nit: trailing `;` is not needed) and not bothering much about empty directories.
