From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.nix-develop-nvim: init at 2023-01-10
Date: Tue, 10 Jan 2023 15:41:45 +0000
Message-ID: <209949.rc1065940896@nixpkgs.nixlore.dev>
In-Reply-To: <209949.patch.a1cdb52f4a26@nixpkgs.nixlore.dev>
References: <209949@nixpkgs.nixlore.dev> <209949.patch.a1cdb52f4a26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209949#discussion_r1065940896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -46,6 +46,9 @@ stdenv.mkDerivation ({
>        $CC -fPIC -c src/scanner.c -o scanner.o $CFLAGS
>      fi
>      $CC -fPIC -c src/parser.c -o parser.o $CFLAGS
> +    if [[ -e parser ]]; then
> +      rm -r parser
> +    fi

```suggestion
    rm -rf parser
```
this would functionally be the same
