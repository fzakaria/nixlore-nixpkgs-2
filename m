From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sun, 09 Apr 2023 20:55:57 +0000
Message-ID: <225496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add a generator for translating Nix values to Lua values. Not yet used within this repository, but useful for writing Neovim Lua configs that can benefit from settings merges.

`mkLuaInline` - is there for lifting string as a plain Lua code that requires no escapes. E.g. call vim Lua functions.

Main use-case is to write config module for `neovim-lspconfig` and benefit from settings being merged.

Example:
```nix
toLua {} {
  cmd = [
    "${pkgs.nodePackages.typescript-language-server}/bin/typescript-language-server" "--stdio"
    "--tsserver-path" "${pkgs.nodePackages.typescript}/lib/node_modules/typescript/lib/"
  ];
  settings.workspace.library = mkLuaInline ''vim.api.nvim_get_runtime_file("", true)'';
}
```
```lua
{
  cmd = {
    "/nix/store/gyan9yc62dlqd63vb03ydd4ahnzjamnp-typescript-language-server-2.1.0/bin/typescript-language-server",
    "--stdio",
    "--tsserver-path",
    "/nix/store/dsjnz3gk4imdpby5s7g71schw1jyf207-typescript-4.8.4/lib/node_modules/typescript/lib/"
  },
  settings = {
    workspace = {
      library = (vim.api.nvim_get_runtime_file("", true))
    }
  }
}
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

P.S. Inspired by `toDhall` 1cd48efa96bc677bfbf7111bd116d092521c3914

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225496
base-commit: e78d25df6f1036b3fa76750ed4603dd9d5fe90fc
