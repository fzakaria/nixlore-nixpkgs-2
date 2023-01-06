From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add `buildGrammar` to `passthru`
Date: Fri, 06 Jan 2023 11:30:40 +0000
Message-ID: <209198.c1373499778@nixpkgs.nixlore.dev>
In-Reply-To: <209198@nixpkgs.nixlore.dev>
References: <209198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209198#issuecomment-1373499778
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda
> > The tree-sitter packaging was not intended to be called from outside, especially build-grammar.nix does not have a stable interface.
> 
> I would want to hear from Profpatsch
> 
> if we do end up exposing `buildGrammar`, I would also want to have `nvim-treesitter` use `tree-sitter.buildGrammar` instead (changing this line into `inherit (tree-sitter) buildGrammar;`):

I really don't like the current packaging of `tree-sitter` parsers. They lean to `neovim`'s expected file structure and the only users are `neovim` and `emacs`. But since `tree-sitter` is a library, users can write custom parsers and programs using it. If the build function is not exposed, users need to re-implement it or `import` it via path anyway.
