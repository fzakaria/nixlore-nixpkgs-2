From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: bundle treesitter parsers
Date: Sun, 23 Apr 2023 12:27:58 +0000
Message-ID: <227159.rc1174572042@nixpkgs.nixlore.dev>
In-Reply-To: <227159.rc1172741438@nixpkgs.nixlore.dev>
References: <227159@nixpkgs.nixlore.dev> <227159.rc1172741438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227159#discussion_r1174572042
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -119,7 +121,18 @@ in
> [...]
> +    '' + lib.concatStrings (lib.mapAttrsToList
> +      (language: src: ''
> +        ln -s \
> +          ${tree-sitter.buildGrammar {
> +            inherit language src;
> +            version = "neovim-${version}";
> +          }}/parser \
> +          $out/lib/nvim/parser/${language}.so

is $out/lib/nvim  in runtimepath directory ? seems like it can't find the grammars, `:help lua` doesn't give me syntax highlighting. `$out/share/nvim/runtime/parser`  should work. I can't help but feel like you are going to prove me wrong once again xD
