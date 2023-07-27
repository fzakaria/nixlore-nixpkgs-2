From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdb: fix charset issue on darwin, missing libiconv
Date: Thu, 27 Jul 2023 09:43:06 +0000
Message-ID: <245576.rc1276027027@nixpkgs.nixlore.dev>
In-Reply-To: <245576.patch.364d0e7bec29@nixpkgs.nixlore.dev>
References: <245576@nixpkgs.nixlore.dev> <245576.patch.364d0e7bec29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245576#discussion_r1276027027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -57,7 +57,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [ ncurses readline gmp mpfr expat libipt zlib zstd guile sourceHighlight ]
>      ++ lib.optional pythonSupport python3
>      ++ lib.optional doCheck dejagnu
> -    ++ lib.optional enableDebuginfod (elfutils.override { enableDebuginfod = true; });
> +    ++ lib.optional enableDebuginfod (elfutils.override { enableDebuginfod = true; })
> +    ++ lib.optionals stdenv.isDarwin [ libiconv ];

```suggestion
    ++ lib.optional stdenv.isDarwin libiconv;
```
