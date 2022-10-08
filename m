From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Sat, 08 Oct 2022 18:15:09 +0000
Message-ID: <185719.c1272371905@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#issuecomment-1272371905
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be a regression, checked https://github.com/nix-community/luarocks-nix/commit/a42c46075118680d425b85f7b3551c22efa41e8d
```
❯ git status
HEAD detached at a42c460
nothing to commit, working tree clean
❯ nix develop . -c luarocks nix 'http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip'
Initialized empty Git repository in /run/user/1000/nix-shell.int8Ew/git-checkout-tmp-4KGRwATX/lsqlite3_fsl09y.zip/.git/
fatal: http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip/info/refs not valid: could not determine hash algorithm; is this a git repository?
fatal: http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip/info/refs not valid: could not determine hash algorithm; is this a git repository?
fatal: http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip/info/refs not valid: could not determine hash algorithm; is this a git repository?
fatal: http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip/info/refs not valid: could not determine hash algorithm; is this a git repository?
Unable to checkout HEAD from http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip.
Call to nix-prefetch-git --fetch-submodules --quiet http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip failed

Error: LuaRocks 3.9.1 bug (please report at https://github.com/luarocks/luarocks/issues).
Arch.: linux-x86_64
src/luarocks/cmd/nix.lua:442: attempt to concatenate local 'storePath' (a nil value)
stack traceback:
        src/luarocks/cmd/nix.lua:442: in function <src/luarocks/cmd/nix.lua:377>
        (tail call): ?
        [C]: in function 'xpcall'
        src/luarocks/cmd.lua:672: in function 'run_command'
        /home/spencer/github/luarocks-nix/src/bin/luarocks:36: in main chunk
        [C]: ?
```
