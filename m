From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix build
Date: Wed, 29 Dec 2021 13:58:16 +0000
Message-ID: <152555.c1002607157@nixpkgs.nixlore.dev>
In-Reply-To: <152555@nixpkgs.nixlore.dev>
References: <152555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152555#issuecomment-1002607157
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152555` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hedgedoc

I think the last error shouldn't be there though, when running the hedgehoc binary without any arguments:
```
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
2021-12-29T13:57:32.812Z warn: 	Neither 'domain' nor 'CMD_DOMAIN' is configured. This can cause issues with various components.
Hint: Make sure 'protocolUseSSL' and 'urlAddPort' or 'CMD_PROTOCOL_USESSL' and 'CMD_URL_ADDPORT' are configured properly.
2021-12-29T13:57:32.814Z warn: 	Session secret not set. Using random generated one. Please set `sessionSecret` in your config.json file. All users will be logged out.
2021-12-29T13:57:32.831Z error: 	uncaughtException: Dialect needs to be explicitly supplied as of v4.0.0
Error: Dialect needs to be explicitly supplied as of v4.0.0
    at new Sequelize (/nix/store/kqv3jhz0mwdavzfi8lzljk1wn1vdqs65-HedgeDoc-1.9.2/node_modules/sequelize/lib/sequelize.js:275:13)
    at Object.<anonymous> (/nix/store/kqv3jhz0mwdavzfi8lzljk1wn1vdqs65-HedgeDoc-1.9.2/lib/models/index.js:26:15)
    at Module._compile (node:internal/modules/cjs/loader:1101:14)
    at Object.Module._extensions..js (node:internal/modules/cjs/loader:1153:10)
    at Module.load (node:internal/modules/cjs/loader:981:32)
    at Function.Module._load (node:internal/modules/cjs/loader:822:12)
    at Module.require (node:internal/modules/cjs/loader:1005:19)
    at require (node:internal/modules/cjs/helpers:102:18)
    at Object.<anonymous> (/nix/store/kqv3jhz0mwdavzfi8lzljk1wn1vdqs65-HedgeDoc-1.9.2/app.js:27:16)
    at Module._compile (node:internal/modules/cjs/loader:1101:14)
    at Object.Module._extensions..js (node:internal/modules/cjs/loader:1153:10)
    at Module.load (node:internal/modules/cjs/loader:981:32)
    at Function.Module._load (node:internal/modules/cjs/loader:822:12)
    at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:81:12)
    at node:internal/main/run_main_module:17:47
```
