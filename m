From: "Mazurel" <Mazurel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ferdi: missing dependency
Date: Wed, 11 Nov 2020 12:15:12 +0000
Message-ID: <103440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103440
X-GitHub-Login: Mazurel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ferdi is missing sqlite dependecy when running without an online account.
```bash
$ nix-env --query | grep ferdi
ferdi-5.5.0
$ ferdi
Gtk-Message: 12:55:57.238: Failed to load module "canberra-gtk-module"
(electron) The default value of app.allowRendererProcessReuse is deprecated, it is currently "false".  It will change to be "true" in Electron 9.  For more information please check https://github.com/electron/electron/issues/18397
(node:11024) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
(node:11024) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
(node:11024) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
(node:11024) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
Starting local server on port 45569
Knex: run
$ npm install sqlite3 --save
Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func (electron/js2c/asar.js:140:31)
    at process.func [as dlopen] (electron/js2c/asar.js:140:31)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1016:18)
    at Object.func (electron/js2c/asar.js:140:31)
    at Object.func [as .node] (electron/js2c/asar.js:149:18)
    at Module.load (internal/modules/cjs/loader.js:816:32)
    at Module._load (internal/modules/cjs/loader.js:728:14)
    at Module._load (electron/js2c/asar.js:717:26)
    at Function.Module._load (electron/js2c/asar.js:717:26)
    at Module.require (internal/modules/cjs/loader.js:853:19)
    at require (internal/modules/cjs/helpers.js:74:18)
    at Object.<anonymous> (/nix/store/zhqskvfxn74syxhfck1910pigffkrdac-ferdi-5.5.0/opt/Ferdi/resources/app.asar/node_modules/sqlite3/lib/sqlite3.js:4:15)
    at Module._compile (internal/modules/cjs/loader.js:968:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:986:10)
    at Module.load (internal/modules/cjs/loader.js:816:32)
    at Module._load (internal/modules/cjs/loader.js:728:14)
info: serving app on http://127.0.0.1:45569
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install ferdi.
2. Select "Use Ferdi without an Account"
3. Crash (stderr above)

**Expected behavior**
Not crash.

**Additional context**
When selecting any other option, Ferdi works correctly.

If you have got the same issue and want to select some other option, all you need to do is to remove config files:
```bash
rm -rf ~/.config/Ferdi
```
**Notify maintainers**
@davidtwco

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 21.03.git.945f9c5f615 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(mateusz): `"home-manager, nixpkgs-21.03pre250878.a52e974cff8"`
 - channels(root): `"home-manager, nixos-21.03pre250878.a52e974cff8, nixos-hardware"`
 - nixpkgs: `/home/mateusz/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: franz
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103440
