From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openrussian-cli package cannot find necessary Lua modules
Date: Mon, 14 Mar 2022 14:04:09 +0000
Message-ID: <164118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164118
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `openrussian-cli` package cannot find necessary Lua modules.

```
/nix/store/5gm4rzsdd40i9ph97bxs5bwrfanmg11v-lua-5.3.6/bin/lua: openrussian.lua:3: module 'luasql.sqlite3' not found:
	no field package.preload['luasql.sqlite3']
	no file './share/lua/5.3/luasql/sqlite3.lua'
	no file './luasql/sqlite3.lua'
	no file './luasql/sqlite3/init.lua'
	no file './lib/lua/5.3/luasql/sqlite3.so'
	no file './luasql/sqlite3.so'
	no file './lib/lua/5.3/loadall.so'
	no file './lib/lua/5.3/luasql.so'
	no file './luasql.so'
	no file './lib/lua/5.3/loadall.so'
stack traceback:
	[C]: in function 'require'
	openrussian.lua:3: in main chunk
	[C]: in ?
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpksg#openrussian-cli`
2. `openrussian` 

### Notify maintainers
@vs49688 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.26, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220313_7abce04`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164118
