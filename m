From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim wrapper fails to build for some plugins
Date: Tue, 11 Oct 2022 03:22:05 +0000
Message-ID: <189804.c1274036004@nixpkgs.nixlore.dev>
In-Reply-To: <189804@nixpkgs.nixlore.dev>
References: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1274036004
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting something with the same error message on current master (b7fa69bbea93d990454dbf42f310de1af8940459, aarch64-darwin), but I haven't done much debugging yet. Weirdly after applying the debugging patch in https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1250332129, the build succeeds, and it seems to be related to the verbosity level. `-V7rplugin.log` and below fail, while `-V8rplugin.log` succeeds (the default is `-V10`, according to the [docs](https://neovim.io/doc/user/starting.html#-V)).

Reproduction:
```
❯ nix-build -j1 -E '
  let pkgs = import ./. {}; in
  pkgs.neovim.override {
    withNodeJs = true;
    configure.packages.test = with pkgs.vimPlugins; { start = [ coc-nvim vim-better-whitespace vim-polyglot ]; };
  }
'
this derivation will be built:
  /nix/store/5h5kpb164d2hdczm0ynlsw2zhw02m993-neovim-0.8.0.drv
building '/nix/store/5h5kpb164d2hdczm0ynlsw2zhw02m993-neovim-0.8.0.drv'...
Generating remote plugin manifest
=11;?(BError detected while processing StdinReadPost Autocommands for "*":

E495: no autocommand file name to substitute for "<afile>"
Error detected while processing BufEnter Autocommands for "*"..function <SNR>6_d
etect_indent:
line   10:
E495: no autocommand file name to substitute for "<afile>"
Error detected while processing BufWinEnter Autocommands for "*":
E495: no autocommand file name to substitute for "<afile>"
Error detected while processing BufEnter Autocommands for "*"..function <SNR>6_d
etect_indent:
line   10:
E495: no autocommand file name to substitute for "<afile>"
Error detected while processing BufWinEnter Autocommands for "*":
E495: no autocommand file name to substitute for "<afile>"
Error detected while processing BufEnter Autocommands for "*"..function <SNR>6_d
etect_indent:
line   10:
E495: no autocommand file name to substitute for "<afile>"
remote/host: generated rplugin manifest: /nix/store/hqyfmcis07dz107mjd8kbzdipma4
2ib5-neovim-0.8.0/rplugin.vim112Vim: Error reading input, exiting...

Error detected while processing command line..BufWinLeave Autocommands for "*":
E495: no autocommand file name to substitute for "<afile>"
E495: no autocommand file name to substitute for "<afile>"
-- More --Vim: Finished.
Press ENTER or type command to continue
Generating rplugin.vim failed!
```
