From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Update grammars
Date: Fri, 19 May 2023 18:48:43 +0000
Message-ID: <232633.c1555091501@nixpkgs.nixlore.dev>
In-Reply-To: <232633@nixpkgs.nixlore.dev>
References: <232633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232633#issuecomment-1555091501
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of specifying a branch, we can also do this:
> 
> ```diff
> --- a/pkgs/development/tools/parsing/tree-sitter/default.nix
> +++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -62,12 +62,14 @@ let
>            inherit version;
>            src = grammar.src or (fetchGrammar grammar);
>            location = grammar.location or null;
> +          generate = grammar.generate or false;
>          };
>        grammars' = import ./grammars { inherit lib; } // extraGrammars;
>        grammars = grammars' //
>          { tree-sitter-ocaml = grammars'.tree-sitter-ocaml // { location = "ocaml"; }; } //
>          { tree-sitter-ocaml-interface = grammars'.tree-sitter-ocaml // { location = "interface"; }; } //
>          { tree-sitter-org-nvim = grammars'.tree-sitter-org-nvim // { language = "org"; }; } //
> +        { tree-sitter-sql = grammars'.tree-sitter-sql // { generate = true; }; } //
>          { tree-sitter-typescript = grammars'.tree-sitter-typescript // { location = "typescript"; }; } //
>          { tree-sitter-tsx = grammars'.tree-sitter-typescript // { location = "tsx"; }; } //
>          { tree-sitter-markdown = grammars'.tree-sitter-markdown // { location = "tree-sitter-markdown"; }; } //
> ```

That would be also possible. However, I think that the ability to chose branch might be handy so I would keep it the way it is, unless you have a strong preference toward `generate`.
