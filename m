From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: restore 'Configured with:' output on 'gcc -v' output
Date: Sat, 08 Jul 2023 12:43:05 +0000
Message-ID: <241980.rc1257259345@nixpkgs.nixlore.dev>
In-Reply-To: <241980.patch.41b146ff40ad@nixpkgs.nixlore.dev>
References: <241980@nixpkgs.nixlore.dev> <241980.patch.41b146ff40ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241980#discussion_r1257259345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -185,8 +185,9 @@ preConfigure() {
> 
>  postConfigure() {
> -    # Don't store the configure flags in the resulting executables.
> -    sed -e '/TOPLEVEL_CONFIGURE_ARGUMENTS=/d' -i Makefile
> +    # Avoid store paths when embedding ./configure flags into gcc.
> +    # Mangled arguments are still useful when reporting bugs upstream.
> +    sed -e '/TOPLEVEL_CONFIGURE_ARGUMENTS=/ s@'$NIX_STORE'/[a-z0-9]\{32\}-@/<<NIX>>/@g' -i Makefile

We can't use /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee ?
