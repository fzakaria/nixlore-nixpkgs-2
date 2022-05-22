From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: make static binaries not depend on Nix store paths
Date: Sun, 22 May 2022 04:50:13 +0000
Message-ID: <172892.rc878793282@nixpkgs.nixlore.dev>
In-Reply-To: <172892.rc878754018@nixpkgs.nixlore.dev>
References: <172892@nixpkgs.nixlore.dev> <172892.rc878754018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172892#discussion_r878793282
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -43,7 +43,17 @@ stdenv.mkDerivation rec {
> [...]
>        "--enable-sp-funcs"
>        "--enable-term-driver"
> -    ];
> +  ] ++ lib.optionals (stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isStatic) [
> +      # For static binaries, the point is to have a standalone binary with
> +      # minimum dependencies. So here we make sure that binaries using this
> +      # package won't depend on a terminfo database located in the Nix store.
> +      "--with-terminfo-dirs=${lib.concatStringsSep ":" [

It looks like putting the store path at the beginning of the default search path won't actually change the behavior on NixOS.

On NixOS systems, the store path is searched last because NixOS sets the `TERMINFO_DIRS` environment variable to make ncurses search for the Nix profile paths first. This way, it becomes possible for users to make system-wide changes to the terminfo database.

https://github.com/NixOS/nixpkgs/blob/4f390b19e90fde4f729d52f887ab4410a104d6c3/nixos/modules/config/terminfo.nix#L39-L41

Looking at the man page for terminfo, the store path will still be used as a fallback path after this change:

> Fetching Compiled Descriptions
>     The ncurses library searches for terminal descriptions in several places.  It uses only the first description found.  The
>     library  has a compiled-in list of places to search which can be overridden by environment variables.  Before starting to
>     search, ncurses eliminates duplicates in its search list.
>
>     •   If the environment variable TERMINFO is set, it is interpreted as the pathname of a directory containing the compiled
>         description you are working on.  Only that directory is searched.
>
>     •   If TERMINFO is not set, ncurses will instead look in the directory $HOME/.terminfo for a compiled description.
>
>     •   Next,  if  the  environment  variable TERMINFO_DIRS is set, ncurses will interpret the contents of that variable as a
>         list of colon-separated directories (or database files) to be searched.
>
>         An empty directory name (i.e., if the variable begins or ends with a colon, or contains adjacent  colons)  is  inter‐
>         preted as the system location /nix/store/s1jg1iav1d9wgvcikybj2xizaj52a9ga-ncurses-6.2/share/terminfo.
>
>     •   Finally, ncurses searches these compiled-in locations:
>
>         •   a list of directories (no default value), and
>
>         •   the  system  terminfo directory, /nix/store/s1jg1iav1d9wgvcikybj2xizaj52a9ga-ncurses-6.2/share/terminfo (the com‐
>             piled-in default).

I also corrected the original PR description, because I realized that static binaries would work across different NixOS systems as long as `TERMINFO_DIRS` is left unchanged.
