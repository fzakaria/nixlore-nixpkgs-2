From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sile: 0.12.4
Date: Fri, 04 Mar 2022 06:33:45 +0000
Message-ID: <162514.c1058876853@nixpkgs.nixlore.dev>
In-Reply-To: <162514@nixpkgs.nixlore.dev>
References: <162514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162514#issuecomment-1058876853
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something wrong with the `lua` interpreter created by `lua.withPackages` - building only the `luaEnv` derivation and then running `cat ./result/bin/lua` gives:

```bash
#! /nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash -e
export LUA_PATH=${LUA_PATH-';;'}
export LUA_CPATH=${LUA_CPATH-';;'}
exec "/nix/store/bw9qp32a5q07xla9r2gkj1lji9h9hb64-lua-5.2.4/bin/lua"  "$@"
```

Whereas upstream on the sile repo, where the nixpkgs flake input is 31ffc50c571e6683e9ecc9dbcbd4a8e9914b4497 from the 21st of September, the `lua` from the `luaEnv` derivation has:

```bash
#! /nix/store/qfb4j7w2fjjq953nd9xncz5mymj5n0kb-bash-5.1-p8/bin/bash -e
export LUA_PATH=${LUA_PATH-';;'}
export LUA_PATH=$LUA_PATH${LUA_PATH:+';'}'/nix/store/a7mrmvg20w8v5krm6wjdzxphc5d376n7-lua-5.2.4-env/share/lua/5.2/?.lua;/nix/store/a7mrmvg20w8v5krm6wjdzxphc5d376n7-lua-5.2.4-env/share/lua/5.2/?/init.lua'
export LUA_CPATH=${LUA_CPATH-';;'}
export LUA_CPATH=$LUA_CPATH${LUA_CPATH:+';'}'/nix/store/a7mrmvg20w8v5krm6wjdzxphc5d376n7-lua-5.2.4-env/lib/lua/5.2/?.so'
exec "/nix/store/j6fiysph6gy416c2g6f7v3z4askb1fcr-lua-5.2.4/bin/lua"  "$@"
```

As you can see, here the `LUA_` env vars include the values of the `luaEnv` derivation, in which `cassowary` and all other lua deps are installed.

So to summarize, this error doesn't show up locally because the nixpkgs used in `flake.lock` is outdated, and does not include the nixpkgs bug that broke the lua environments (what do you think @teto ?).

In general @alerque, you should update the nix dependencies every once in a while with `nix flake update --commit-lock-file` and then run `nix build -L` so you'd be able to catch such issues earlier - as any issue that requires changes to nixpkgs.

> (truncated because this isn't the first run attempt that shows the initial part of the build)

I think you can see a full build log with `nix log nixpkgs#sile`. Also using `-L` which is equivalent to `--print-build-logs` in `nix run` and `nix build` is something you may want to start using.
