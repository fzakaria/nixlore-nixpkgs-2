From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elinks: 0.13.2 -> 0.13.5
Date: Sat, 10 Oct 2020 14:27:56 +0000
Message-ID: <100152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100152
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

elinks doesn't build at the moment, because it depends on a spidermonkey version marked as insecure.  (I don't know who changed the dependency to `spidermonkey_38`; the only supported version is 17.)

Also: new upstream release.  According to the description, we're already tracking the felinks fork.  Now we're fetching the github release directly instead of fetching the debian sources.

I've also disabled javascript support because we do not package spidermonkey 17.  Even if we did, it's outdated and shouldn't be used in a web browser.  Upstream is working on this: https://github.com/rkd77/felinks/issues/29
Closes #71063

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100152
base-commit: b13bb2402be929ad85bb96e5f7ef64f66892e903
