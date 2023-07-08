From: "davidpfarrell" <davidpfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Sat, 08 Jul 2023 19:50:46 +0000
Message-ID: <145634.c1627476963@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-1627476963
X-GitHub-Login: davidpfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was in the process of creating a new issue but luckily discovered this so I'll share my thoughts/findings here:

---

The [decision](https://github.com/NixOS/nixpkgs/commit/7fd0d020a559780d881ca46de336ab4a789c9f0f#diff-54a0c0fa5bfc62ede90d1e4b9e7e10226650ec9ae2587fdea489a4cc3d7c6745R17) to symlink `yarn` to `bin/yarn.js` instead of `bin/yarn` makes it impossible invoke yarn directly using a custom node version.

The [official yarn package](https://github.com/yarnpkg/yarn/tree/master/bin) has `yarn` as a shell script and `yarn.js` as a node script

_bin/yarn_
```bash
#!/bin/sh
```
_bin/yarn.js_
```bash
#!/usr/bin/env node
```
Additionally, `yarn.js` will use whichever `node` version is first on the path.

HOWEVER, after being nixified, the `#!` expressions become hard-coded and we lose the dynamic nature of the original:

_fresh install of yarn_
```bash
$ nix-shell -p yarn

$ which yarn
/nix/store/xblz3z89rsnfmmj1zyji3n3v2rvrp2m4-yarn-1.22.19/bin/yarn
```
_check path-installed commands_
```shell
$ ls -l `dirname \`which yarn\``

total 0
lrwxr-xr-x 1 root nixbld 27 Dec 31  1969 yarn -> ../libexec/yarn/bin/yarn.js
lrwxr-xr-x 1 root nixbld 27 Dec 31  1969 yarnpkg -> ../libexec/yarn/bin/yarn.js
```
_check #! settings of installed commands_
```shell
$ head -1 `dirname \`realpath \\\`which yarn\\\`\``/yarn{,.js}

==> /nix/store/xblz3z89rsnfmmj1zyji3n3v2rvrp2m4-yarn-1.22.19/libexec/yarn/bin/yarn <==
#!/nix/store/ka6rabx4lz7m3habrjhh8hvbgxbz8r98-bash-5.2-p15/bin/sh

==> /nix/store/xblz3z89rsnfmmj1zyji3n3v2rvrp2m4-yarn-1.22.19/libexec/yarn/bin/yarn.js <==
#!/nix/store/kvlngvm6agicknyj02m93zbql3g39kw2-nodejs-18.15.0/bin/node
```
So when `yarn.js` is invoked directly, it will ALWAYS use whichever version of node is hard-coded in the `#!`.

However, if we could invoke the yarn shell script, it will check the path for which node version to use.

My recommended fix:

Modify the nix pkg installation steps to symlink `yarn` to the `yarn` shell script and not the `yarn.js` node script.

Additionally, I think hard-coding the #! in the `yarn.js` script is a bit of a bug, but not sure if there's a configuration option in the nixpkg to skip the fixup for that script?
