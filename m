From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoPackage: support go modules
Date: Sun, 27 Sep 2020 01:50:19 +0000
Message-ID: <98903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98903
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set `moduleDir` to enable new behaviour, empty string for root module,
so it's backward compatible. When new behaviour enabled, it will:
- omit submodules (subdirectoires which contains go.mod)
- able to fetch specific submodules in a repo

make shellHook work with multiple major versions

###### Motivation for this change

To make `vgo2nix` work with go modules better, we find `buildGoPackage` need to handle some go modules rules:
- omit submodules
- fetch a specific submodule in a repo
- change nix-shell to work with submodules or major versions.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98903
base-commit: 84d74ae9c9cbed73274b8e4e00be14688ffc93fe
