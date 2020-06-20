From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: fix error of gvim when guiSupport = false
Date: Sat, 20 Jun 2020 09:06:08 +0000
Message-ID: <91150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91150
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Otherwise, with the following overlay:
```nix
self: super:
{
  vim_configurable = super.vim_configurable.override {
    guiSupport = "false";
  };
}
```
The build fails for me with:
```
make[1]: Leaving directory '/build/source/src'
patchelf: getting info about '/nix/store/lqzr05k54c9g9dq3x84savln6l0gvbmd-vim_configurable-8.2.0701/bin/gvim': No such file or directory
builder for '/nix/store/rlillrjcg6isab31j30z6nvgxn7yz248-vim_configurable-8.2.0701.drv' failed with exit code 1
error: build of '/nix/store/rlillrjcg6isab31j30z6nvgxn7yz248-vim_configurable-8.2.0701.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91150
base-commit: 1351ed529dbbd563e34d65194ca31e491627fa62
