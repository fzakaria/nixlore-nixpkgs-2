From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Prefer `pname` and `version` in `mkDerivation`s instead of `name`
Date: Tue, 18 May 2021 02:43:36 +0000
Message-ID: <123438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123438
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In pursuit of https://github.com/NixOS/nixpkgs/issues/103997, I present this PR which AFAICT gets rid of most if not all of the remaining usages of `name` in `mkDerivations`. I did a search through `pkgs/`, and fixed each manually.

I only tackled `mkDerivations` with "literal" `name` usage. Functions that generate `mkDerivation`s with `name` are another beast. Also batch files for things like node/yarn/etc we're skipped. Instances of `mkDerivation` outside of `pkgs/` were not addressed.

Logs for `nixpkgs-review wip` can be found here: https://gist.github.com/samuela/a71de800aef3e31a2e0e116b10ff0aa5. There are three failures, but they seem unrelated to the changes in this PR. Perhaps these should packages should be marked broken?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123438
base-commit: 594fbfe27905f2fd98d9431038814e497b4fcad1
