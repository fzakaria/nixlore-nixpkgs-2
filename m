From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/miniflux: add database.* options
Date: Sun, 10 Jan 2021 02:24:35 +0000
Message-ID: <108906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108906
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nixpkgs/issues/108386

From here someone (@bricewge? @nornagon? :heart:) should make a PR to:
- replace the `database.password` option with a `database.passwordFile` option
- add a `database.socket` option and start using socket authentication by default to avoid passwords entirely

Note that while this PR does add a `password` option, storing a plain-text password in the nix store, the value was already being placed in the nix store - I'm just making it explicit so no one is mistaken in what they are doing when they use this module. We really need an additional PR to replace `database.password` with `database.passwordFile` as mentioned above.

If anyone is interested in writing such a PR but needs some advice I'd be more than willing to share my thoughts.

ping @Criena for testing.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108906
base-commit: 6ac771d917baa4c8cc21c4fcd9814e36a3d7c616
