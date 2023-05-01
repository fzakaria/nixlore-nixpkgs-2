From: "ernestre" <ernestre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins.markdown-preview-nvim: fix plugin dependencies
Date: Mon, 01 May 2023 08:57:37 +0000
Message-ID: <229257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229257
X-GitHub-Login: ernestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Reverting package.json changes to the [previous version](https://github.com/NixOS/nixpkgs/commit/78c16ea2aee7ed2cd1fe887e0e532a57968592a2#diff-975a3c27ece42d3f2afbc464deb9e43d4c0f8ea7f4e60756a60db7d57d58c5d8), because it breaks the plugin.

Current version of package.json installs incorrect dependencies, the plugin expects [app](https://github.com/iamcco/markdown-preview.nvim/blob/master/app/package.json) dependencies instead of [root](https://github.com/iamcco/markdown-preview.nvim/blob/master/package.json).

Error example:
```
node:internal/modules/cjs/loader:1078
  throw err;
  ^
Error: Cannot find module 'tslib'
Require stack:
- /nix/store/rg7nwn36rm5xc15x48y2baidlqy3w857-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/index.js
- /nix/store/rg7nwn36rm5xc15x48y2baidlqy3w857-vimplugin-markdown-preview.nvim-2022-05-13/app/index.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1075:15)
    at Module._load (node:internal/modules/cjs/loader:920:27)
    at Module.require (node:internal/modules/cjs/loader:1141:19)
    at require (node:internal/modules/cjs/helpers:110:18)
    at Object.<anonymous> (/nix/store/rg7nwn36rm5xc15x48y2baidlqy3w857-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/index.js:3:17)
    at Module._compile (node:internal/modules/cjs/loader:1254:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1308:10)
    at Module.load (node:internal/modules/cjs/loader:1117:32)
    at Module._load (node:internal/modules/cjs/loader:958:12)
    at Module.require (node:internal/modules/cjs/loader:1141:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/rg7nwn36rm5xc15x48y2baidlqy3w857-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/index.js',
    '/nix/store/rg7nwn36rm5xc15x48y2baidlqy3w857-vimplugin-markdown-preview.nvim-2022-05-13/app/index.js'
  ]
}
Node.js v18.16.0
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229257
base-commit: f2e9a130461950270f87630b11132323706b4d91
