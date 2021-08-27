From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: add support for debuginfod
Date: Fri, 27 Aug 2021 02:27:52 +0000
Message-ID: <112455.rc697107945@nixpkgs.nixlore.dev>
In-Reply-To: <112455.patch.581cff21364a@nixpkgs.nixlore.dev>
References: <112455@nixpkgs.nixlore.dev> <112455.patch.581cff21364a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112455#discussion_r697107945
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -48,7 +49,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ ncurses readline gmp mpfr expat libipt zlib guile ]
>      ++ lib.optional pythonSupport python3
> -    ++ lib.optional doCheck dejagnu;
> +    ++ lib.optional doCheck dejagnu
> +    ++ lib.optional debuginfodSupport (elfutils.override { debuginfodSupport = true; });

```suggestion
    ++ lib.optional debuginfodSupport (elfutils.override { enableDebuginfod = true; });
```

maybe consider naming gdb's option `enableDebuginfod` as well for consistency
