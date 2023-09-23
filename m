From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Sat, 23 Sep 2023 16:03:24 +0000
Message-ID: <244696.c1732349543@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1732349543
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda Er yes, by start time I mean vim/neovim start time (not nix, as you said).

Admittedly this is vim/neovim specific, but the way the pack is generated if I print `vim.api.nvim_list_runtime_paths()` as vim starts, then it has every individual grammar path under `/nix/store/*-vim-pack-dir/pack/myNeovimPackages/start/*` (which I presume tree-sitter ends up searching all of them for `<lang>.so` find the correct grammar).

My impression is that normally nvim-treesitter (not sure if this is a treesitter thing in general?) is expecting a single directory containing all of the `*.so` files so that it can find them in a single pass?
