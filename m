From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.markdown-preview-nvim doesn't build after an update because of a missing node dependency
Date: Mon, 30 May 2022 21:33:44 +0000
Message-ID: <175524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175524
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `vimPlugins.markdown-preview-nvim`

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8bawhfmsl3xs4lildgwf8llqcxin2byw-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/gm7v5lr1ng6jaqa3m880wsnrmphzbq8q-fix-node-paths.patch
patching file autoload/health/mkdp.vim
patching file autoload/mkdp/rpc.vim
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13
strip is /nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/strip
patching script interpreter paths in /nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13
/nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/install.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/0d3wgx8x6dxdb2cpnq105z23hah07z7l-bash-5.1-p16/bin/sh"
/nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/0d3wgx8x6dxdb2cpnq105z23hah07z7l-bash-5.1-p16/bin/bash"
checking for references to /build/ in /nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13...
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
node:internal/modules/cjs/loader:936
  throw err;
  ^

Error: Cannot find module '@chemzqm/neovim'
Require stack:
- /nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/preloadmodules.js
- /nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/load.js
- /nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/index.js
- /nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/index.js
    at Function.Module._resolveFilename (node:internal/modules/cjs/loader:933:15)
    at Function.Module._load (node:internal/modules/cjs/loader:778:27)
    at Module.require (node:internal/modules/cjs/loader:1005:19)
    at require (node:internal/modules/cjs/helpers:102:18)
    at Object.<anonymous> (/nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/preloadmodules.js:3:16)
    at Module._compile (node:internal/modules/cjs/loader:1105:14)
    at Object.Module._extensions..js (node:internal/modules/cjs/loader:1159:10)
    at Module.load (node:internal/modules/cjs/loader:981:32)
    at Function.Module._load (node:internal/modules/cjs/loader:822:12)
    at Module.require (node:internal/modules/cjs/loader:1005:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/preloadmodules.js',
    '/nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/load.js',
    '/nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/lib/app/index.js',
    '/nix/store/hhh0zdi1cyr3n706swpg2c4hbh7j3ll2-vimplugin-markdown-preview.nvim-2022-05-13/app/index.js'
  ]
}
```
### Additional context
I updated the vim plugins in https://github.com/NixOS/nixpkgs/pull/175324 and mistakenly added the new `@chemzqm/neovim` node dependency of markdown-preview-nvim to the generated pkgs/development/node-packages/node-packages.nix, I was informed of the problem [here](https://github.com/NixOS/nixpkgs/pull/175488#issuecomment-1141445954) when someone re-generated that file. I have trouble finding the proper place to add it now, pinging the relevant people to point me in the right direction.

### Notify maintainers
@oxalica

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.9-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(dettorer): `"nixgl, nixpkgs, stable-21.11"`
 - nixpkgs: `/home/dettorer/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175524
