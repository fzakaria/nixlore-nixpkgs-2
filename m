From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: adopt a new format for pkgs/misc/vim-plugins/vim-plugin-names and maintainers/scripts/luarocks-packages.csv
Date: Mon, 30 Aug 2021 23:56:27 +0000
Message-ID: <136248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136248
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to improve the way neovim plugins are handled. Traditionnally vim plugins are written in vimscript which lacks a dependency management system and so vim plugins tended to have no dependencies. There is now a vibrant community writing lua plugins which is a language with better tooling, notably luarocks that allows to specify dependencies in a rockspec file, for instance https://github.com/lewis6991/gitsigns.nvim/blob/main/gitsigns.nvim-scm-1.rockspec#L17.

I've made substantial changes to our lua infrastructure so we can leverage the rockspec in git repos directly (bypassing luarocks.org) in https://github.com/NixOS/nixpkgs/pull/134336.

The format of maintainers/scripts/luarocks-packages.csv has grown into a less practical csv file with format
`name,src,ref,server,version,luaversion,maintainers`
One of the appeal of using csv was that one could comment lines but now that the updater uses the python csv reader, it's not straightforward anymore (the python updater should be changed), also https://github.com/NixOS/nixpkgs/pull/134336#discussion_r690403986 mentioned it was not ideal.

These new neovim plugins tend to be more neovim plugins and so we may need to think where to register those packages, (in
pkgs/misc/vim-plugins/vim-plugin-names or in maintainers/scripts/luarocks-packages.csv ?).
Also pkgs/misc/vim-plugins/vim-plugin-names could use some additional fields like the `maintainers` one.
Overall it would be nice if both files could share a similar format. Some kind of jsonc (with comment support) maybe.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136248
