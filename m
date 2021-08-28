From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Sat, 28 Aug 2021 08:07:12 +0000
Message-ID: <135841.c907591305@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-907591305
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please integrate the node package into our `nodePackages` in `pkgs/development/node-packages` set. 12000 lines of code for a single package is too much.

@Mic92 So in general I agree. I've updated the PR to do this (not yet fully cleaned up). The problem is that TCC needs its `devDependencies` to build which are not included in `nodePackages`. This results in build failure:

```
Error: Cannot find module 'node-addon-api'
Require stack:
- /nix/store/xhnnim063mxkv7y2810yr75zn7j429r5-tuxedo-control-center-1.0.14/lib/node_modules/tuxedo-control-center/[eval]
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:889:15)
    at Function.Module._load (internal/modules/cjs/loader.js:745:27)
    at Module.require (internal/modules/cjs/loader.js:961:19)
    at require (internal/modules/cjs/helpers.js:92:18)
    at [eval]:1:1
    at Script.runInThisContext (vm.js:134:12)
    at Object.runInThisContext (vm.js:310:38)
    at internal/process/execution.js:81:19
    at [eval]-wrapper:6:22
    at evalScript (internal/process/execution.js:80:60) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/xhnnim063mxkv7y2810yr75zn7j429r5-tuxedo-control-center-1.0.14/lib/node_modules/tuxedo-control-center/[eval]'
  ]
```

Other people seem to have this problem when packaging as well (see https://github.com/svanderburg/node2nix/issues/149), without any clear solution. Do you have a pointer?
