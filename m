From: "P1n3appl3" <P1n3appl3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coq_nvim and chadtree neovim plugins are packaged improperly
Date: Sun, 12 Mar 2023 20:31:45 +0000
Message-ID: <196279.c1465292906@nixpkgs.nixlore.dev>
In-Reply-To: <196279@nixpkgs.nixlore.dev>
References: <196279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196279#issuecomment-1465292906
X-GitHub-Login: P1n3appl3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dark-ether
I took a look at this with @rrbutani for COQ and we figured out how to manage the deps with nix. It requires just a bit of patching to force COQ to use the nix-managed python, removing a check about virtualenvs, and producing a lockfile to convince it that we fetched the deps. See [here](https://github.com/P1n3appl3/config/blob/eeaf13433a38dd28682b6daa4b2c9f6cce895d70/.config/nixpkgs/vim.nix#L56-L100) for our patches. Note that this _still_ requires enabling `g.coq_settings.xdg`, but you won't need to run `:COQDeps` after installing with nix. I imagine the process would be pretty similar for CHADtree, and if this method is deemed "not too gross/fragile" then maybe it'd be good to add it to the [nixpkgs vim plugin overrides](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/editors/vim/plugins/overrides.nix).
