From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustPlatform: importCargoLock may accept lockText instead of lockFile as a param
Date: Sun, 30 May 2021 14:05:59 +0000
Message-ID: <124961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124961
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`importCargoLock` as it is now has a major limitation: due to IFD being disabled in hydra, we have to maintain a copy of `Cargo.lock` for every packaged crate within nixpkgs, which is not easy. However like what we've done with `hackage-packages.nix`, we may automatically generate a combined nix expression of `Cargo.lock` in its text form from all the rust crates packaged into something like `crates-packages.nix`. To accomplish that, we may extend the params of `importCargoLock` to accept a string instead of a path.

backgroud: `nix-prefetch-url` and friends enable us to calculate the hashes of source trees beforehand, however for language specific package managements, such as cargo or go mod, there had been nothing better than inserting a fake hash then parsing the error log. With the introduction of `importCargoLock`, we can calculate a `derivation` beforehand, which is a large step ahead. But unlike a short hash, there's no good way of inserting a `derivation` into generated nix expressions to be tracked by version controls. Meanwhile the language specific locks themselves are easier to tackle with, which motivates this pull request.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124961
base-commit: 544db849a172f03c7eda038705e303e94bf5a53e
