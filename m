From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim module: Filetype seems detected by filetype.lua but is not applied
Date: Mon, 08 May 2023 19:44:20 +0000
Message-ID: <230649.c1538944568@nixpkgs.nixlore.dev>
In-Reply-To: <230649@nixpkgs.nixlore.dev>
References: <230649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230649#issuecomment-1538944568
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried to reproduce the issue with the following process:

```console
[contrib] $ nix develop
[contrib] $ cd ../build
[build] $ cmake -DCMAKE_INSTALL_PREFIX=$HOME/nvim  ../
[build] $ make install
[build] $ cd
[home] $ nvim/bin/nvim --clean -u issue.lua
```

I cannot reproduce, this time the `json` filetype is applied to `file.nosj`.

@doronbehar Just to be sure I have understood correctly what you meant by "I can confirm, with `neovim-unwrapped` tested", did you also reproduce the issue?

Is there a difference between the `neovim-unwrapped` derivation and the `nvim` executable built through the `nix develop` environment?
