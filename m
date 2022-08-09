From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lsqlite3complete: init at 0.9.5-1
Date: Tue, 09 Aug 2022 17:20:26 +0000
Message-ID: <185719.c1209656091@nixpkgs.nixlore.dev>
In-Reply-To: <185719@nixpkgs.nixlore.dev>
References: <185719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185719#issuecomment-1209656091
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvm, figured it out. For future reference:

Add to the top of `src/bin/luarocks`:
```lua
package.loaded["luarocks.core.hardcoded"] = { SYSCONFDIR = [[/nix/store/y6ck6hwqyl0a9731dmv6a3q3dxc0xl37-luarocks-3.9.0/etc/luarocks]] }
```
Run:
`LUA_PATH='./src/?.lua;./src/?/init.lua' lua src/bin/luarocks`
