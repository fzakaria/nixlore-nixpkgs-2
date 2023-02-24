From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Fri, 24 Feb 2023 20:31:29 +0000
Message-ID: <217216.rc1117608601@nixpkgs.nixlore.dev>
In-Reply-To: <217216.rc1112515640@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev> <217216.rc1112515640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#discussion_r1117608601
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -105,6 +108,48 @@ let
> [...]
>  
> +
> +  configWithGrammarSources = grammarFn:
> +    let
> +      # Since names aren't readable from the imported object, map each
> +      # object to { "tree-sitter-xyz": "tree-sitter-xyz" }
> +      selectedNames = grammarFn (builtins.mapAttrs (k: v: k) grammarSources);
> +      selectedGrammars = builtins.listToAttrs (builtins.map (x: { name = x; value = grammarSources.${x}; }) selectedNames);

instead you could add an attribute to sources: `sources = mapAttrs (k: v: v // { grammarName = k }) grammarSources`
