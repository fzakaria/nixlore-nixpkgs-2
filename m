From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongosh package uses wrong node version v14.20.0 but needs >= 16.15.0
Date: Fri, 19 Aug 2022 03:03:36 +0000
Message-ID: <187337.c1220190737@nixpkgs.nixlore.dev>
In-Reply-To: <187337@nixpkgs.nixlore.dev>
References: <187337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187337#issuecomment-1220190737
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating this by cloning nixpkgs and making this change:
```diff
modified   pkgs/development/tools/mongosh/generate.sh
@@ -16,6 +16,6 @@ node2nix \
     --output gen/packages.nix \
     --composition gen/composition.nix \
     --strip-optional-dependencies \
-    --nodejs-14
+    --nodejs-16
 
 popd 1>/dev/null
```
Then I ran ./generate.sh and saw it changed stuff, then did this:
```sh
$ nix-build -A mongosh
/nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4
$ nix-build -A mongosh
/nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4
$ /nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/
bin/          node_modules/ 
$ /nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/bin/mongosh.js 
node:internal/modules/cjs/loader:936
  throw err;
  ^

Error: Cannot find module '@mongosh/errors'
Require stack:
- /nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/node_modules/@mongosh/cli-repl/lib/arg-parser.js
- /nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/node_modules/@mongosh/cli-repl/lib/index.js
- /nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/node_modules/@mongosh/cli-repl/lib/run.js
- /nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/bin/mongosh.js
    at Function.Module._resolveFilename (node:internal/modules/cjs/loader:933:15)
    at Function.Module._load (node:internal/modules/cjs/loader:778:27)
    at Module.require (node:internal/modules/cjs/loader:1005:19)
    at require (node:internal/modules/cjs/helpers:102:18)
    at Object.<anonymous> (/nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/node_modules/@mongosh/cli-repl/lib/arg-parser.js:7:18)
    at Module._compile (node:internal/modules/cjs/loader:1105:14)
    at Object.Module._extensions..js (node:internal/modules/cjs/loader:1159:10)
    at Module.load (node:internal/modules/cjs/loader:981:32)
    at Function.Module._load (node:internal/modules/cjs/loader:822:12)
    at Module.require (node:internal/modules/cjs/loader:1005:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/node_modules/@mongosh/cli-repl/lib/arg-parser.js',
    '/nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/node_modules/@mongosh/cli-repl/lib/index.js',
    '/nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/node_modules/@mongosh/cli-repl/lib/run.js',
    '/nix/store/9a7k7jmsznjqjwsv0dwl5mhyannvga41-mongosh-1.5.4/lib/node_modules/mongosh/bin/mongosh.js'
  ]
}
```
I'm not sure why this happened or what to do now.
