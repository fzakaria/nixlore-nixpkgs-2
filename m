From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim module: Filetype seems detected by filetype.lua but is not applied
Date: Mon, 08 May 2023 13:37:54 +0000
Message-ID: <230649.c1538376713@nixpkgs.nixlore.dev>
In-Reply-To: <230649@nixpkgs.nixlore.dev>
References: <230649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230649#issuecomment-1538376713
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, with `neovim-unwrapped` tested.

IIRC @teto has some kind of development environment for Neovim? via [`contrib/flake.nix`](https://github.com/neovim/neovim/blob/master/contrib/flake.nix)? Perhaps after cloning `neovim`'s source, cd to the `contrib` directory and run:

```
nix build
./result/bin/nvim --clean -u issue.lua
```

That will build neovim from source. Note however, that the smallest change to the source, will require a full rebuild. You can also run something like this:

```
[contrib] $ nix develop
[contrib] $ mkdir ../build && cd ../build
[build] $ cmake -DCMAKE_INSTALL_PREFIX=$PWD/install-prefix  ../
[build] $ make install
[build] $ $PWD/install-prefix/bin/nvim ...
```

If you want to test a small change to the default `runtime` directory, you can edit it directly after installed, or edit the git tracked files and then run `rm -r $PWD/install-prefix` and run `make install` again.
