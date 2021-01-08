From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhall-json: fix to work with newer tasty
Date: Fri, 08 Jan 2021 11:20:40 +0000
Message-ID: <108765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108765
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`dhall-json` does not compile on `haskell-updates` right now. It has a dependency on tasty-silver and this in turn only
compiles if we supply a newer version of tasty. This PR therefore overrides `tasty-hunit` to use `tasty_1_4_0_2`.

**Disclaimer:** I'm super new to the Haskell part of Nixpkgs so apologies if I missed something really obvious in retrospect ^_^

Tested it with `nix-build -A dhall-json` on MacOS and NixOS and a quick `dhall-to-json --version` which is now at `1.7.4`

~~Will run `nixpkgs-review` now.~~
```
2 packages updated:
dhall-json dhall-lsp-server
```
no apparent problems

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108765
base-commit: 3cb97685577782c49f91d85f7312da80dcd4df18
