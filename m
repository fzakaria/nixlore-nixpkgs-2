From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Fri, 08 Sep 2023 04:51:14 +0000
Message-ID: <253879.c1711070736@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1711070736
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried regenerating the lock files using `npm install --package-lock-only` but it attempts and fails to build the entire project when I do that? Wtf?

Anyhow, I tried the master branch where I can rebuild the lockfile and this is the error now:
```
Validating consistency between /private/tmp/nix-build-appium-2.1.3.drv-0/source/package-lock.json and /nix/store/vbf37p84ibgxfl09wqa2ph67hwpc1gas-appium-2.1.3-npm-deps/package-lock.json
Installing dependencies
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: chai@4.3.7
npm WARN node_modules/chai
npm WARN   dev chai@"4.3.8" from the root project
npm WARN   3 more (chai-as-promised, mocha-chai-jest-snapshot, sinon-chai)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer chai@">= 2.1.2 < 5" from chai-as-promised@7.1.1
npm WARN node_modules/chai-as-promised
npm WARN   dev chai-as-promised@"7.1.1" from the root project
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: chai@4.3.7
npm WARN node_modules/chai
npm WARN   dev chai@"4.3.8" from the root project
npm WARN   3 more (chai-as-promised, mocha-chai-jest-snapshot, sinon-chai)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer chai@"^4.3.6" from mocha-chai-jest-snapshot@1.1.4
npm WARN node_modules/mocha-chai-jest-snapshot
npm WARN   dev mocha-chai-jest-snapshot@"1.1.4" from the root project
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: chai@4.3.7
npm WARN node_modules/chai
npm WARN   dev chai@"4.3.8" from the root project
npm WARN   3 more (chai-as-promised, mocha-chai-jest-snapshot, sinon-chai)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer chai@"^4.0.0" from sinon-chai@3.7.0
npm WARN node_modules/sinon-chai
npm WARN   dev sinon-chai@"3.7.0" from the root project
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@">=7.0.0" from eslint-config-prettier@8.10.0
npm WARN node_modules/eslint-config-prettier
npm WARN   dev eslint-config-prettier@"9.0.0" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@">=7.0.0" from eslint-config-prettier@8.10.0
npm WARN node_modules/eslint-config-prettier
npm WARN   dev eslint-config-prettier@"9.0.0" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^7 || ^8.2.0" from eslint-find-rules@4.1.0
npm WARN node_modules/eslint-find-rules
npm WARN   dev eslint-find-rules@"4.1.0" from the root project
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^2 || ^3 || ^4 || ^5 || ^6 || ^7.2.0 || ^8" from eslint-plugin-import@2.28.1
npm WARN node_modules/eslint-plugin-import
npm WARN   dev eslint-plugin-import@"2.28.1" from the root project
npm WARN   3 more (eslint-import-resolver-typescript, ...)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^2 || ^3 || ^4 || ^5 || ^6 || ^7.2.0 || ^8" from eslint-plugin-import@2.28.1
npm WARN node_modules/eslint-plugin-import
npm WARN   dev eslint-plugin-import@"2.28.1" from the root project
npm WARN   3 more (eslint-import-resolver-typescript, ...)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^2 || ^3 || ^4 || ^5 || ^6 || ^7.2.0 || ^8" from eslint-plugin-import@2.28.1
npm WARN node_modules/eslint-plugin-import
npm WARN   dev eslint-plugin-import@"2.28.1" from the root project
npm WARN   3 more (eslint-import-resolver-typescript, ...)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^2 || ^3 || ^4 || ^5 || ^6 || ^7.2.0 || ^8" from eslint-plugin-import@2.28.1
npm WARN node_modules/eslint-plugin-import
npm WARN   dev eslint-plugin-import@"2.28.1" from the root project
npm WARN   3 more (eslint-import-resolver-typescript, ...)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^2 || ^3 || ^4 || ^5 || ^6 || ^7.2.0 || ^8" from eslint-plugin-import@2.28.1
npm WARN node_modules/eslint-plugin-import
npm WARN   dev eslint-plugin-import@"2.28.1" from the root project
npm WARN   3 more (eslint-import-resolver-typescript, ...)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@">=7.0.0" from eslint-plugin-mocha@10.1.0
npm WARN node_modules/eslint-plugin-mocha
npm WARN   dev eslint-plugin-mocha@"10.1.0" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@">=7.0.0" from eslint-plugin-mocha@10.1.0
npm WARN node_modules/eslint-plugin-mocha
npm WARN   dev eslint-plugin-mocha@"10.1.0" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@">=7.0.0" from eslint-plugin-mocha@10.1.0
npm WARN node_modules/eslint-plugin-mocha
npm WARN   dev eslint-plugin-mocha@"10.1.0" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^7.0.0 || ^8.0.0" from eslint-plugin-promise@6.1.1
npm WARN node_modules/eslint-plugin-promise
npm WARN   dev eslint-plugin-promise@"6.1.1" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^7.0.0 || ^8.0.0" from eslint-plugin-promise@6.1.1
npm WARN node_modules/eslint-plugin-promise
npm WARN   dev eslint-plugin-promise@"6.1.1" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm WARN ERESOLVE overriding peer dependency
npm WARN While resolving: appium-monorepo@0.0.0
npm WARN Found: eslint@8.47.0
npm WARN node_modules/eslint
npm WARN   dev eslint@"8.48.0" from the root project
npm WARN   10 more (@eslint-community/eslint-utils, ...)
npm WARN 
npm WARN Could not resolve dependency:
npm WARN peer eslint@"^7.0.0 || ^8.0.0" from eslint-plugin-promise@6.1.1
npm WARN node_modules/eslint-plugin-promise
npm WARN   dev eslint-plugin-promise@"6.1.1" from the root project
npm WARN   2 more (@appium/eslint-config-appium, @appium/eslint-config-appium-ts)
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/@tsconfig%2fnode14 failed: cache mode is 'only-if-cached' but no cached response is available.

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/vbf37p84ibgxfl09wqa2ph67hwpc1gas-appium-2.1.3-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`

```
