From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: add org grammar
Date: Tue, 16 Nov 2021 16:07:37 +0000
Message-ID: <145940.c970423808@nixpkgs.nixlore.dev>
In-Reply-To: <145940@nixpkgs.nixlore.dev>
References: <145940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145940#issuecomment-970423808
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvim-treesitter/nvim expects a parser with the filetype as name

Yes, that's it. I was just confused because the output of the tree-sitter grammar is a file called `parser` (which is actually a shared lib). That file is then symlinked into nvim-treesitters directory and the filename of the *symlink* is used to register the parser under the appropriate name.

Now this leaves us at the same problem as before: let's say someone comes up with another org parser and we'd like to use it in neovim as well. If we want to make orgmode.nvim work, we have to call the orgmode.nvim parser `org.so`, so that name has already been taken and we cannot use it for our hypothetical org parser.

So I think if we want to use a different name for the org nvim parser, we either have to rename it upstream or patch orgmode.nvim. What do you think? Am I missing something?
