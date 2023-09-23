From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Sat, 23 Sep 2023 16:38:55 +0000
Message-ID: <244696.c1732360859@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1732360859
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but the way the pack is generated if I print `vim.api.nvim_list_runtime_paths()` as vim starts, then it has every individual grammar path under `/nix/store/*-vim-pack-dir/pack/myNeovimPackages/start/*`

This was done in #201548, before splitting them into dependencies, multiple versions of nvim-treesitter from transitive dependencies would conflict with each other and only one set of grammars would be used, and `vimPlugins.extend` had to be used to get around that. The PR has a more detailed description.

Maybe try profiling this with a clean config, and if this has some performance implication, please open a new issue (since this is quite off-topic for this PR), and we can try to find a better solution.
