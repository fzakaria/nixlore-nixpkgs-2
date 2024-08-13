From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin specific snippets
Date: Tue, 13 Aug 2024 17:20:33 +0000
Message-ID: <172538.c2286747259@nixpkgs.nixlore.dev>
In-Reply-To: <172538@nixpkgs.nixlore.dev>
References: <172538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172538#issuecomment-2286747259
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrcjkb @GaetanLepage after I've patched sqlite.nvim to remove the need for the snippet, I felt guilty. We should not patch plugins at the risk of maddening maintainers.

 so I thought of 2 things to tackle the issue:
1. reproducing the unwrapped/wrapped nix way, aka `sqlite.nvim-wrapped` would have `sqlite.nvim` as a dependency plus the snippet `let g:sql_clib_path = '${pkgs.sqlite.out}/lib/libsqlite3.so'`
2. add a `passthru.initRc` that contains the snippet so users are free to use it directly, as well as us in the nixpkgs infrastructure (to setup tests for instance).

I believe 1 adds too much boilerplate. 2 seems more straightforward and generic. We could have an option in the neovim wrapper that auto-adds passthru.initRc when available as well. 

What do you think ?
