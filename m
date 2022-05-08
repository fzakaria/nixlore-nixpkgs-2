From: "mraxilus" <mraxilus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim missing libstdc++.so.6
Date: Sun, 08 May 2022 10:57:37 +0000
Message-ID: <130152.c1120396114@nixpkgs.nixlore.dev>
In-Reply-To: <130152@nixpkgs.nixlore.dev>
References: <130152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130152#issuecomment-1120396114
X-GitHub-Login: mraxilus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeing this problem since updating to neovim 7.0

Same here, after trying many of the suggested solutions I came up with the following:

1. Close all running Neovim instances.
2. Delete all installed plugins: `rm -rf ~/.config/nvim/plugged`.
3. Delete all cached files: `rm -rf ~/.local/share/nvim`.
4. Reinstall nvim plugins: `:PlugInstall`.
5. Reinstall nvim-treesitter parsers: `:TSUpdate all`.

These commands assume you are using Vim Plug for your plugin management.
