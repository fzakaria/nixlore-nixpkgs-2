From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] units: fix build with enableCurrenciesUpdater=false; pythonPackages=null;
Date: Wed, 20 Jul 2022 05:29:48 +0000
Message-ID: <182172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Units allows to build it without a python dependency by setting { enableCurrenciesUpdater=false; pythonPackages=null; }.  Unfortunately this feature is currently broken due to two problems:

1. The `pythonEnv` string is part of the builder environment, so it is    not evaluated lazily.  This means that `pythonPackages==null` will    always cause eval to fail.

2. `pythonEnv` is used unconditionally in an antiquotation in the    `prePatch` phase; if it is null this will fail.

Let's fix these so we can build a pythonless "units" package.

This is helpful when cross-compiling, because right now a lot of python packages (especially python-cryptography) fail to cross-compile.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] mips64el-linux, cross from x86_64-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182172
base-commit: 0d67d568c9f1c21ff1b839a485a908e8129b0070
