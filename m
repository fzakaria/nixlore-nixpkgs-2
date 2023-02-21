From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add wrapper to run command line with grammar sources
Date: Tue, 21 Feb 2023 04:16:59 +0000
Message-ID: <217216.rc1112515640@nixpkgs.nixlore.dev>
In-Reply-To: <217216.patch.32abfde77f08@nixpkgs.nixlore.dev>
References: <217216@nixpkgs.nixlore.dev> <217216.patch.32abfde77f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217216#discussion_r1112515640
X-GitHub-Login: mrene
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

not super proud of this, but the name of the imported grammar isn't available in the existing derivations, so keeping it around and matching it back works, and keeps the same familiar syntax of `withX(p: [...])` while still being able to linkFarm with the appropriate name. I'm opened to improvements suggestions.
