From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Sat, 18 Feb 2023 09:00:30 +0000
Message-ID: <216237.rc1110914375@nixpkgs.nixlore.dev>
In-Reply-To: <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1110914375
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -171,9 +173,8 @@ let
>        then ["--enable-multilib" "--disable-libquadmath"]
>        else ["--disable-multilib"])
>      ++ lib.optional (!enableShared) "--disable-shared"
> -    ++ [
> -      (lib.enableFeature enablePlugin "plugin")
> -    ]
> +    ++ [ (lib.enableFeature enablePlugin "plugin") ]
> +    ++ [ (lib.enableFeature enableGdbPlugin "libcc1") ]

Looking at https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=libcc1/configure.ac;h=e9f6a13e17210a2965be959c6c44f896cde19c59;hb=HEAD looks like `libcc1` does not work for static static-only builds (should be the same limitation as plugins) and for targets that don't have UNIX socket APIs (also sound niche).

Generally I would suggest only providing `--disable-<foo>` variant and never use `--enable-<variant>` to rely on defaults for more obscure libraries as they frequently have somewhat complex support matrix.

Should be OK for this case. The only minor annoyance is the rebuilds that probably could be avoided by  `--disable-<foo>`.
