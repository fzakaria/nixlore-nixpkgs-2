From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix build and update to v2.0.2
Date: Mon, 23 Oct 2023 15:40:42 +0000
Message-ID: <253235.c1775485577@nixpkgs.nixlore.dev>
In-Reply-To: <253235@nixpkgs.nixlore.dev>
References: <253235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253235#issuecomment-1775485577
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When coder is built from 3184b552a72ffac3335f5b35520b8b0984c0742b (with or without the change suggested in https://github.com/NixOS/nixpkgs/pull/253235#discussion_r1344397277) `coder login …` seems to assume that `stty` is at `/bin/stty`:
```bash
# in my local Git clone of https://github.com/NixOS/nixpkgs
nix run '.#gh' -- pr checkout 253235
vim pkgs/development/tools/coder/default.nix  # optionally add line `export ESBUILD_BINARY_PATH=${ESBUILD_BINARY_PATH}` after line 75
NIXPKGS_ALLOW_UNFREE=1 nix run --impure '.#coder' -- login https://coder.infs.ch
```
gives me the output
```
version mismatch: client v2.0.2, server v2.2.0+d756e93                                                          
download the server version with: 'curl -L https://coder.com/install.sh | sh -s -- --version 2.2.0'
Your browser has been opened to visit:

	https://coder.infs.ch/cli-auth

> Paste your token here: 
running command "coder login": paste token prompt:     
    github.com/coder/coder/cli.(*RootCmd).login.func1  
        github.com/coder/coder/cli/login.go:248        
  - failed turning off console echo for password entry:
	no such file or directory                              

```
without actually letting me paste the token. (Inspired by https://github.com/NixOS/nixpkgs/issues/17872#issuecomment-1175771990) I was able to work around that by first running
```bash
sudo ln -s $(which stty) /bin/stty
```
but I assume the proper solution is to patch `coder` to depend on a packages providing `stty` and to use `stty` from there.
