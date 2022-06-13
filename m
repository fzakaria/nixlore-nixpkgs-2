From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Mon, 13 Jun 2022 11:50:16 +0000
Message-ID: <177375.c1153818883@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1153818883
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvim started with `-u` will not read your HOME's init.vim. In the case of nix, it's expected, you want a deterministic neovim install and so it should ignore what's in your home, in a sense we should always wrap neovim even with an empty config.
It's possible to escape this by sourcing the user init.vim from the generated /nix/store/...-init.vim.
You can disable the behavior by overriding the wrapRc. Home-manager's installs writes its file in ~/.config/nvim/init.vim and so the behavior is more what you are looking for possibly.
