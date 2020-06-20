From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: improve luajit support
Date: Sat, 20 Jun 2020 09:08:16 +0000
Message-ID: <91151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Without this configure flag, Vim uses LuaJIT's Lua which is OK, but it won't use it's JIT features.

While testing this change with the following overlay:
```nix
self: super: {
  vim_configurable = super.vim_configurable.override {
    lua = self.luajit;
    python = self.python3;
  };
}
```
BTW I encountered an unrelated issue at the build:
```
make[1]: Leaving directory '/build/source/src'
patchelf: getting info about '/nix/store/sjfqj8zhj0qrp01w53j35raj822ry8la-vim_configurable-8.2.0701/bin/gvim': No such file or directory
```
When I also added `guiSupport = "false"` to the overlay. I don't know why I never had that error when I disabled GUI support before, but I fixed it at https://github.com/NixOS/nixpkgs/pull/91150 .

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91151
base-commit: e0ece5aebe886d11c9e14f054e0af3cec3a60636
