From: "samb96" <samb96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.galaxyline-nvim: init at 2020-12-14
Date: Tue, 15 Dec 2020 02:58:19 +0000
Message-ID: <106931.c745019564@nixpkgs.nixlore.dev>
In-Reply-To: <106931@nixpkgs.nixlore.dev>
References: <106931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106931#issuecomment-745019564
X-GitHub-Login: samb96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I use this plugin to customize neovim, it fails to build.

This is the expression I used:
```nix
{ pkgs }:

pkgs.neovim.override {
  configure = {
    packages.myVimPackage = with pkgs.vimPlugins; {
      start = [ galaxyline-nvim ];
      opt = [ ];
    };
  };
}
```

This is the output:
```
$ nix-build --no-out-link ./test-nvim.nix --arg pkgs 'import ./nixpkgs {}'
these derivations will be built:
  /nix/store/xmpr2c4wydvxpp4f6801n3a36n8dapkk-neovim-0.4.4.drv
building '/nix/store/xmpr2c4wydvxpp4f6801n3a36n8dapkk-neovim-0.4.4.drv'...
Generating remote plugin manifest
Error detected while processing BufEnter Autocommands for "*":
E5105: Error while calling lua chunk: ...ck/myVimPackage/start/galaxyline-nvim/lua/galaxyline.lua:192: attempt to index field 'bo' (a nil value)
Error detected while processing BufWinEnter Autocommands for "*":
E5105: Error while calling lua chunk: ...ck/myVimPackage/start/galaxyline-nvim/lua/galaxyline.lua:192: attempt to index field 'bo' (a nil value)
Error detected while processing BufEnter Autocommands for "*":
E5105: Error while calling lua chunk: ...ck/myVimPackage/start/galaxyline-nvim/lua/galaxyline.lua:192: attempt to index field 'bo' (a nil value)
remote/host: generated rplugin manifest: /nix/store/f1nf4gzj6p9r1mg6if5g6gzdcvx2as9f-neovim-0.4.4/rplugin.vim
Generating rplugin.vim failed!
builder for '/nix/store/xmpr2c4wydvxpp4f6801n3a36n8dapkk-neovim-0.4.4.drv' failed with exit code 1
error: build of '/nix/store/xmpr2c4wydvxpp4f6801n3a36n8dapkk-neovim-0.4.4.drv' failed
```
