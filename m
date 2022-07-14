From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua-packages: fix eval failure when cross-compiling
Date: Thu, 14 Jul 2022 16:43:48 +0000
Message-ID: <181302.c1184662727@nixpkgs.nixlore.dev>
In-Reply-To: <181302@nixpkgs.nixlore.dev>
References: <181302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181302#issuecomment-1184662727
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still issues with luaPackages but at least its possible to try to cross-compile now

```
$ nix build ".#pkgsCross.aarch64-multiplatform.luaPackages.lua-zlib"
this derivation will be built:
  /nix/store/z3vm02478rj6i9965dwg3nzib5yynkby-lua5.2-lua-zlib-1.2-2-aarch64-unknown-linux-gnu.drv
building '/nix/store/z3vm02478rj6i9965dwg3nzib5yynkby-lua5.2-lua-zlib-1.2-2-aarch64-unknown-linux-gnu.drv'...
lua5.2-lua-zlib> unpacking sources
lua5.2-lua-zlib> unpacking source archive /nix/store/y5jqqn3d8p014xxxysdcvm1s4fqyg4f3-lua-zlib-a305d98
lua5.2-lua-zlib> source root is lua-zlib-a305d98
lua5.2-lua-zlib> patching sources
lua5.2-lua-zlib> updateAutotoolsGnuConfigScriptsPhase
lua5.2-lua-zlib> configuring
lua5.2-lua-zlib> building
lua5.2-lua-zlib> installing
lua5.2-lua-zlib> /nix/store/w79l1yy98igp2ikprwj5i4f8r1l687sa-luarocks-aarch64-unknown-linux-gnu-3.9.0/bin/.luarocks-wrapped: line 2: package.loaded[luarocks.core.hardcoded]: command not found
lua5.2-lua-zlib> /nix/store/w79l1yy98igp2ikprwj5i4f8r1l687sa-luarocks-aarch64-unknown-linux-gnu-3.9.0/bin/.luarocks-wrapped: /nix/store/w79l1yy98igp2ikprwj5i4f8r1l687sa-luarocks-aarch64-unknown-linux-gnu-3.9.0/bin/luarocks: line 3: syntax error near unexpected token `]]'
lua5.2-lua-zlib> /nix/store/w79l1yy98igp2ikprwj5i4f8r1l687sa-luarocks-aarch64-unknown-linux-gnu-3.9.0/bin/.luarocks-wrapped: /nix/store/w79l1yy98igp2ikprwj5i4f8r1l687sa-luarocks-aarch64-unknown-linux-gnu-3.9.0/bin/luarocks: line 3: `package.path=[[/nix/store/w79l1yy98igp2ikprwj5i4f8r1l687sa-luarocks-aarch64-unknown-linux-gnu-3.9.0/share/lua/5.2/?.lua;]] .. package.path'
```
