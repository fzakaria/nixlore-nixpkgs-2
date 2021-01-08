From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treesitter grammars: look for scanner.c
Date: Fri, 08 Jan 2021 05:14:04 +0000
Message-ID: <108639.rc553745742@nixpkgs.nixlore.dev>
In-Reply-To: <108639.rc553226018@nixpkgs.nixlore.dev>
References: <108639@nixpkgs.nixlore.dev> <108639.rc553226018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108639#discussion_r553745742
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -30,7 +30,11 @@ stdenv.mkDerivation {
>      if [ ! -f "$scanner_cc" ]; then
>        scanner_cc=""
>      fi
> -    $CC -I$src/src/ -shared -o parser -Os $src/src/parser.c $scanner_cc -lstdc++
> +    scanner_c="$src/src/scanner.c"
> +    if [ ! -f "$scanner_c" ]; then
> +      scanner_c=""
> +    fi

`scanner_c` would be undefined at the point where you `[ -f "$scanner_c" ]`, so it will always take the "empty $scanner_c" path. It's fine as-is.
