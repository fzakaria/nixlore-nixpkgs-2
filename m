From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.matklad.rust-analyzer: 0.2.834 -> 0.2.975
Date: Mon, 21 Mar 2022 17:33:53 +0000
Message-ID: <165067.c1074209947@nixpkgs.nixlore.dev>
In-Reply-To: <165067@nixpkgs.nixlore.dev>
References: <165067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165067#issuecomment-1074209947
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the same failures occur on master. Think it's missing/can't find `node-pre-gyp`. Here's the end of `nix-build -A theLoungePlugins.plugins.closepms` on master:

```
sh: line 1: node-pre-gyp: command not found
npm ERR! code ELIFECYCLE
npm ERR! syscall spawn
npm ERR! file sh
npm ERR! errno ENOENT
npm ERR! sqlite3@5.0.2 install: `node-pre-gyp install --fallback-to-build`
npm ERR! spawn ENOENT
npm ERR!
npm ERR! Failed at the sqlite3@5.0.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2022-03-21T17_32_23_163Z-debug.log

error: builder for '/nix/store/qqjz1wjl91na10zql30gij66dn1k82ab-thelounge-plugin-closepms-1.0.2.drv' failed with exit code 1;
```
