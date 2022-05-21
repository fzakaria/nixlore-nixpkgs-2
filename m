From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.gdb: fix formatting for 32-bit systems
Date: Sat, 21 May 2022 12:12:25 +0000
Message-ID: <173844.rc878688845@nixpkgs.nixlore.dev>
In-Reply-To: <173844.patch.63d81ddf9f45@nixpkgs.nixlore.dev>
References: <173844@nixpkgs.nixlore.dev> <173844.patch.63d81ddf9f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173844#discussion_r878688845
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -96,6 +97,9 @@ stdenv.mkDerivation rec {
>      "--with-mpfr=${mpfr.dev}"
>      "--with-expat" "--with-libexpat-prefix=${expat.dev}"
>      "--with-auto-load-safe-path=${builtins.concatStringsSep ":" safePaths}"
> +
> +    # Avoid build failures on fresh toolchain when new warnings appear.
> +    "--disable-werror"

💯❤
