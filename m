From: "colin-arnott-xero" <colin-arnott-xero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newman: does not provide binary
Date: Wed, 07 Dec 2022 00:09:12 +0000
Message-ID: <204885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204885
X-GitHub-Login: colin-arnott-xero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```console
[user@localhost:~]$ nix run nixpkgs#newman -- --help
error: unable to execute '/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/bin/node_newman': No such file or directory

[user@localhost:~]$ nix shell nixpkgs#newman

[user@localhost:~]$ ls /nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/bin
ls: cannot access '/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/bin': No such file or directory

```
### Expected behavior
```console
Usage: newman [options] [command]

Options:
  -v, --version               output the version number
  -h, --help                  display help for command

Commands:
  run [options] <collection>  Initiate a Postman Collection run from a given
                              URL or path

To get available options for a command:
  newman <command> -h
```
### Additional context
poking around the output, it does look like we package up the node module, however `lib/node_modules/newman/bin/newman.js
` cannot be invoked directly either
```console
[user@localhost:~]$ /nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/bin/newman.js
node:internal/modules/cjs/loader:998
  throw err;
  ^

Error: Cannot find module 'lru-cache'
Require stack:
- /nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/node_modules/semver/classes/range.js
- /nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/node_modules/semver/classes/comparator.js
- /nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/node_modules/semver/index.js
- /nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/lib/node-version-check/index.js
- /nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/bin/newman.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:995:15)
    at Module._load (node:internal/modules/cjs/loader:841:27)
    at Module.require (node:internal/modules/cjs/loader:1061:19)
    at require (node:internal/modules/cjs/helpers:103:18)
    at Object.<anonymous> (/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/node_modules/semver/classes/range.js:187:13)
    at Module._compile (node:internal/modules/cjs/loader:1159:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1213:10)
    at Module.load (node:internal/modules/cjs/loader:1037:32)
    at Module._load (node:internal/modules/cjs/loader:878:12)
    at Module.require (node:internal/modules/cjs/loader:1061:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/node_modules/semver/classes/range.js',
    '/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/node_modules/semver/classes/comparator.js',
    '/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/node_modules/semver/index.js',
    '/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/lib/node-version-check/index.js',
    '/nix/store/s638nslzfa1bq4qpki4ggb4s3p3z1kam-node_newman-5.2.2/lib/node_modules/newman/bin/newman.js'
  ]
}

Node.js v18.12.1
```
### Notify maintainers
@freezeboy

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(colin.arnott): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/x070biyjfvlvkf7qpypmfspxzy9a3y3n-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204885
