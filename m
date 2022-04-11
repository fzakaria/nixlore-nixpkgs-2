From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: added ts-node
Date: Mon, 11 Apr 2022 12:27:26 +0000
Message-ID: <144802.c1094988200@nixpkgs.nixlore.dev>
In-Reply-To: <144802@nixpkgs.nixlore.dev>
References: <144802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144802#issuecomment-1094988200
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still does not work with `ts-node` v10.7.0:
```
$  nix-build -E 'with import /home/onny/projects/nixpkgs {}; nodePackages.ts-node' 
$ ./result/bin/ts-node 
internal/modules/cjs/loader.js:905
  throw err;
  ^

Error: Cannot find module 'typescript'
Require stack:
- /nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/util.js
- /nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/bin.js
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:902:15)
    at Function.resolve (internal/modules/cjs/helpers.js:107:19)
    at projectLocalResolveHelper (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/util.js:117:24)
    at resolveCompiler (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/configuration.js:229:22)
    at resolveAndLoadCompiler (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/configuration.js:222:26)
    at findAndReadConfig (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/configuration.js:48:28)
    at phase3 (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/bin.js:250:67)
    at bootstrap (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/bin.js:44:30)
    at main (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/bin.js:32:12)
    at Object.<anonymous> (/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/bin.js:519:5) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/util.js',
    '/nix/store/8ym71mrcqfgm954lf07n6rljmk39glcq-ts-node-10.7.0/lib/node_modules/ts-node/dist/bin.js'
  ]
}
```
I guess the best way to solve this is to create a seperate package for `ts-node` with required patches etc.
