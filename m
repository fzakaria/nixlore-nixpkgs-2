From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sat, 05 Nov 2022 22:20:23 +0000
Message-ID: <198606.c1304652059@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#issuecomment-1304652059
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tree-sitter grammars introduce breaking changes, and a version mismatch with nvim-treesitter can cause it to break. if you run neovim with `nvim-treesitter.withPlugins (_: tree-sitter.allGrammars)` and run `:checkhealth`, you can see a bunch of errors from the incompatibilities of tree sitter grammars. I think it is ok that build-grammar.nix is incompatible since the nvim-treesitter grammars are in tree, it's just a little more maintenance hassle if the implementations end up needing to diverge.
