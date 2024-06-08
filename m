From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lgi fails to find cairo
Date: Sat, 08 Jun 2024 20:24:41 +0000
Message-ID: <139159.c2156172046@nixpkgs.nixlore.dev>
In-Reply-To: <139159@nixpkgs.nixlore.dev>
References: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159#issuecomment-2156172046
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also hitting the "attempt to index local 'gobject' (a boolean value)" error, this error made it into branch release-24.05.  Minimal reproduction example:

```
$ nix build nixpkgs/release-24.05#lua51Packages.lgi
$ nix run nixpkgs/release-24.05#lua51Packages.lua
Lua 5.1.5  Copyright (C) 1994-2012 Lua.org, PUC-Rio
> package.cpath = "./result/lib/lua/5.1/?/corelgilua51.so;" .. package.path
> package.path = "./result/share/lua/5.1/?.lua;./result/share/lua/5.1/?/init.lua;" .. package.path
> require('lgi')
./result/share/lua/5.1/lgi/ffi.lua:31: attempt to index local 'gobject' (a boolean value)
stack traceback:
        ./result/share/lua/5.1/lgi/ffi.lua:31: in main chunk
        [C]: in function 'require'
        ./result/share/lua/5.1/lgi/class.lua:21: in main chunk
        [C]: in function 'require'
        ./result/share/lua/5.1/lgi/namespace.lua:18: in main chunk
        [C]: in function 'require'
        ./result/share/lua/5.1/lgi/init.lua:47: in main chunk
        [C]: in function 'require'
        ./result/share/lua/5.1/lgi.lua:19: in main chunk
        [C]: in function 'require'
        stdin:1: in main chunk
        [C]: ?
>
```

It was fine in the last release, a machine of mine using a 4-month-old nixpkgs version also works fine, didn't try to bisect, but here is the log when it runs without error on branch release-23.11:

```
$ nix build nixpkgs/release-23.11#lua51Packages.lgi
$ nix run nixpkgs/release-23.11#lua51Packages.lua
> package.cpath = "./result/lib/lua/5.1/?/corelgilua51.so;" .. package.path
> package.path = "./result/share/lua/5.1/?.lua;./result/share/lua/5.1/?/init.lua;" .. package.path
> require('lgi')
>
```
