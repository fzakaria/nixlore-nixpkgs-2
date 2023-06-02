From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vimPlugins.haskell-tools-nvim
Date: Fri, 02 Jun 2023 22:07:26 +0000
Message-ID: <235660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235660
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build -L 'github:NixOS/nixpkgs/4f53efe34b3a8877ac923b9350c874e3dcd5dc0a#vimPlugins.haskell-tools-nvim'

This commit is master from yesterday.

### Build log
```
building '/nix/store/ks5kc0jyc1qczcvx830vwr7ickakirkz-lua5.1-haskell-tools.nvim-2023-05-29.drv'...
lua5.1-haskell-tools.nvim> structuredAttrs is enabled
lua5.1-haskell-tools.nvim> /nix/store/20bsn3s602zqapvd0m9rhdjbgbjs1wil-stdenv-darwin/setup: line 53: NIX_ATTRS_JSON_FILE: unbound variable
builder for '/nix/store/ks5kc0jyc1qczcvx830vwr7ickakirkz-lua5.1-haskell-tools.nvim-2023-05-29.drv' failed with exit code 1; last 2 log lines:
  structuredAttrs is enabled
  /nix/store/20bsn3s602zqapvd0m9rhdjbgbjs1wil-stdenv-darwin/setup: line 53: NIX_ATTRS_JSON_FILE: unbound variable
error: build of '/nix/store/ks5kc0jyc1qczcvx830vwr7ickakirkz-lua5.1-haskell-tools.nvim-2023-05-29.drv' failed
```
### Additional context

I'm going to switch to ~`lua51Packages.haskell-tools-nvim`, which seems to work.~ that doesn't work, but if I vendor the `vimPlugins` derivation it builds? I'm really not sure what's going on here, at all.

### Notify maintainers

@figsoda merged  #235055 which shows `haskell-tools-nvim` building, two days ago.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs-21.11pre300649.3e0ce8c5d47"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235660
