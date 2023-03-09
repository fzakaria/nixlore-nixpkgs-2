From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: link `$out/share/vim-plugin/${pname}` to `nvim/site`
Date: Thu, 09 Mar 2023 08:14:41 +0000
Message-ID: <220136.c1461533481@nixpkgs.nixlore.dev>
In-Reply-To: <220136@nixpkgs.nixlore.dev>
References: <220136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220136#issuecomment-1461533481
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vim treats `$out/share/vim-plugins` differently then how Neovim treats `$out/share/nvim/site`. Note the difference there is now, with this PR merged, between these directories:

```
/run/current-system/sw/share/vim-plugins
├── fzf -> /nix/store/...-fzf-0.38.0/share/vim-plugins/fzf
└── task -> /nix/store/...-taskwarrior-2.6.2/share/vim-plugins/task
```

```
/run/current-system/sw/share/nvim/site
├── ftdetect -> /nix/store/...-taskwarrior-2.6.2/share/nvim/site/ftdetect
├── plugin -> /nix/store/...-fzf-0.38.0/share/nvim/site/plugin
├── README -> /nix/store/...-taskwarrior-2.6.2/share/nvim/site/README
└── syntax -> /nix/store/...-taskwarrior-2.6.2/share/nvim/site/syntax
```

Vim doesn't treat `$out/share/vim-plugins` as just another `runtimepath`, it treats it as a `pack/system/start` directory containing installed plugins directories. Also it doesn't appear in unwrapped Vim's `runtimepath`. Neovim however reads `$out/share/nvim/site` as a `runtimepath` directory, just like `$out/share/nvim/runtime`.

Now that I think about it, Neovim users that configure their Neovim imperatively, could:

```sh
ln -s /run/current-system/sw/share/vim-plugins ~/.config/nvim/pack/system/start
```

But I don't think it's fair that Neovim users will have to take such a non-trivial action, where for Vim users "things just work". Note that I touched in this PR only packages that already install vim files as part of their `postInstall`, since the packages' default `installPhase` doesn't do that.
