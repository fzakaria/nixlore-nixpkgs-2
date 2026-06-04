From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedoc manage_users looks for a git repository, fails to start
Date: Thu, 04 Jun 2026 23:05:02 +0000
Message-ID: <189213.c4626745119@nixpkgs.nixlore.dev>
In-Reply-To: <189213@nixpkgs.nixlore.dev>
References: <189213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189213#issuecomment-4626745119
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started debugging a bit:

- Script seems to exit when trying to load `../lib/models/`
- When manually trying to run `/path/to/node ../lib/models/` I get the following error:
```
2026-06-04T19:21:03.958Z warn: 	Neither 'domain' nor 'CMD_DOMAIN' is configured. This can cause issues with various components.
Hint: Make sure 'protocolUseSSL' and 'urlAddPort' or 'CMD_PROTOCOL_USESSL' and 'CMD_URL_ADDPORT' are configured properly.
2026-06-04T19:21:03.960Z warn: 	Session secret not set. Using random generated one. Please set `sessionSecret` in your config.json file. All users will be logged out.
2026-06-04T19:21:03.962Z error: 	uncaughtException: Dialect needs to be explicitly supplied as of v4.0.0
Error: Dialect needs to be explicitly supplied as of v4.0.0
    at new Sequelize (/nix/store/v650ymlf91ycvqyyh2xc99gdmllhpqlr-hedgedoc-1.10.8/share/hedgedoc/node_modules/sequelize/lib/sequelize.js:275:13)
    at Object.<anonymous> (/nix/store/v650ymlf91ycvqyyh2xc99gdmllhpqlr-hedgedoc-1.10.8/share/hedgedoc/lib/models/index.js:27:15)
    at Module._compile (node:internal/modules/cjs/loader:1830:14)
    at Object..js (node:internal/modules/cjs/loader:1961:10)
    at Module.load (node:internal/modules/cjs/loader:1553:32)
    at Module._load (node:internal/modules/cjs/loader:1355:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
    at Module.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:154:5)
    at node:internal/main/run_main_module:33:47
```The option `dialect` is part of the database config.
Turns out `manage_users` needs to access the database and therefore needs the configuration specifying the database connection.
When running hedgedoc using the nixos module, the config file lives at `/run/hedgedoc/config.json` and is only readable by root.

-> I found I can use the following workaround to run `manage-users`:
```
nix-shell -p hedgedoc --command 'sudo CMD_CONFIG_FILE=/run/hedgedoc/config.json manage_users --add example@example.com'
```
