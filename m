From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Tue, 29 Mar 2022 00:13:53 +0000
Message-ID: <147658.c1081271754@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-1081271754
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped nvim-treesitter code and the stdc++ flag appears here lua/nvim-treesitter/shell_command_selectors.lua , could you try replacing it with libc ?  Otherwise I've opened this https://github.com/NixOS/nixpkgs/issues/130152  that removes the LD hack. IMO it doesn't make sense to hide it behind a flag either. If you have to override neovim anyway, it's best to have the hack in the overlay rather than in nixpkgs (unless the hack is not one and we can understand why it's needed).
