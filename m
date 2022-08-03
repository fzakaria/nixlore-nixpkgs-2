From: "3nprob" <3nprob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchYarnDeps: Can not find versions shadowed by derivations
Date: Wed, 03 Aug 2022 08:16:57 +0000
Message-ID: <184965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184965
X-GitHub-Login: 3nprob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Current NixOS version of `element-desktop` (1.11.0) builds fine.

It's using [`fetchYarnDeps`](https://github.com/NixOS/nixpkgs/blob/68b71d9e91cf83c8b8ff6891ca284a10fb8ee832/pkgs/applications/networking/instant-messengers/element/element-desktop.nix#L38) for bundling the electron app.

Trying to build 1.11.1, which contains, [this change](https://github.com/vector-im/element-desktop/commit/389f6f43348a562a9c7f3cb7d5e7d05db69250d3#diff-7ae45ad102eab3b6d7e7896acd08c427a9b25b346470d7bc6507b6481575d519R91), fails with this error:
```
yarn install v1.22.18
[1/4] Resolving packages...
yarn install v1.22.18
warning Lockfile has incorrect entry for "@types/node@^17.0.12". Ignoring it.
[1/4] Resolving packages...
warning Lockfile has incorrect entry for "@types/node@16.9.1". Ignoring it.
error Couldn't find any versions for "electron-store" that matches "^6.0.1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
Error: Couldn't find any versions for "@types/node" that matches "^17.0.12" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:50430:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:321:13
Error: Couldn't find any versions for "@types/node" that matches "16.9.1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
    at MessageError.ExtendableBuiltin (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:721:66)
    at new MessageError (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:750:123)
    at NpmResolver.<anonymous> (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:50430:15)
    at Generator.next (<anonymous>)
    at step (/nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:310:30)
    at /nix/store/ciim9vng9jrwrbx2r3wmqss0x1c15i34-yarn-1.22.18/libexec/yarn/lib/cli.js:321:13
```
This is from current 22.05 release branch, so should have 9801e6e53dc321e860c822f7f3c370e76d218a42 already.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to build `element-desktop` but bumping the version to 1.11.1, also updating the package.json and pin.json.

### Notify maintainers
@yu-re-ka  @purefn @sumnerevans

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184965
