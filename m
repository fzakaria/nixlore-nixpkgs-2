From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lowdown: fix dylib on darwin
Date: Mon, 25 Jan 2021 05:49:45 +0000
Message-ID: <110740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110740
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lowdown's dynamic library isn't set up properly on darwin, leading to downstream errors such as:
```
dyld: Library not loaded: liblowdown.so
  Referenced from: /nix/store/d3kin0fzkxkpd9i1fk9j338hb51zcf5q-nix-2.4pre20201205_a5d85d0/bin/nix
  Reason: image not found
```
(https://hydra.nixos.org/build/135748474/nixlog/1)

Previously we only built lowdown statically, so this wasn't an issue until https://github.com/NixOS/nixpkgs/pull/97070 (cc @Ericson2314)

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110740
base-commit: aa8868c7cca8d30706a68a876d048968c83e1cf1
