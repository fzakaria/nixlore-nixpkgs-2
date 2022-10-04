From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Tue, 04 Oct 2022 09:31:44 +0000
Message-ID: <189582.c1266666593@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1266666593
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an old known issue and it was the original reason for marking sile as broken on Darwin but #172749 should have fixed this. @stephank could you test whether #172749 actually did something - test whether creating a `lua.withPackages(ps: with ps; [ ])` creates a binary wrapper or not?

Ah! It looks like that didn't work:

```
$ nix-build -E 'with import ./. { }; lua.withPackages(ps: [ ])'
/nix/store/s1jsckpsqmh8hs108f6xvw8668kdy1qk-lua-5.2.4-env

$ cat /nix/store/s1jsckpsqmh8hs108f6xvw8668kdy1qk-lua-5.2.4-env/bin/lua
#! /nix/store/8q570yrfxa7f2yslrqal1jscx79939dy-bash-5.1-p16/bin/bash -e
export LUA_PATH=${LUA_PATH-';;'}
export LUA_CPATH=${LUA_CPATH-';;'}
exec "/nix/store/h5gas624jl1ibj4265i5v3gc1rzr66yb-lua-5.2.4/bin/lua"  "$@"
```
