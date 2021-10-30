From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adopt a new format for pkgs/misc/vim-plugins/vim-plugin-names and maintainers/scripts/luarocks-packages.csv
Date: Sat, 30 Oct 2021 06:48:03 +0000
Message-ID: <136248.c955160827@nixpkgs.nixlore.dev>
In-Reply-To: <136248@nixpkgs.nixlore.dev>
References: <136248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136248#issuecomment-955160827
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using neovim for a while now and am really liking the Lua use. I'm starting to wonder though if neovim needs its own package infrastructure, separate from `vimPlugins`. I've been using Packer.nvim as a stopgap measure, and it definitely feels very un-Nix to do it this way.

While directly using `luaPackages` for the interface _works_, it feels clunky and inaccurate, since these packages are really neovim-specific.

In that regard, might it be useful to adopt a `neovimPlugins` interface? Based on how it sounds like `luaPackages` is using csv, that might be difficult to implement though. With the addition of dependency integration, jsonc seems like a reasonable choice, but I have to ask then, what is the tradeoff we're making then such that we don't just use nix files for that, either as a single file or as multiple? (I'm familiar with using Nix and nixpkgs, not with the inner workings of nixpkgs (trying to learn though))
