From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treesitter grammars: look for scanner.c
Date: Mon, 08 Feb 2021 22:02:35 +0000
Message-ID: <108639.rc572405933@nixpkgs.nixlore.dev>
In-Reply-To: <108639.patch.e02a1b0bffbf@nixpkgs.nixlore.dev>
References: <108639@nixpkgs.nixlore.dev> <108639.patch.e02a1b0bffbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108639#discussion_r572405933
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -30,7 +30,11 @@ stdenv.mkDerivation {
> [...]
>        scanner_cc=""
>      fi
> -    $CC -I$src/src/ -shared -o parser -Os $src/src/parser.c $scanner_cc -lstdc++
> +    scanner_c="$src/src/scanner.c"
> +    if [ ! -f "$scanner_c" ]; then
> +      scanner_c=""
> +    fi
> +    $CC -I$src/src/ -shared -o parser -Os $src/src/parser.c $scanner_cc $scanner_c -lstdc++

One question I have is: will there ever be a case of a scanner providing both scanner.c and scanner.cc? If so, do we want both of them, or either/or?
