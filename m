From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [haskell-updates] fix hercules-ci-agent (after hackage2nix update to agent 0.7.5)
Date: Fri, 27 Nov 2020 12:51:09 +0000
Message-ID: <105140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105140
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix hercules-ci-agent build on nixos-unstable. (after running hackage2nix, which I'm not supposed to do here)

Broken by in https://github.com/NixOS/nixpkgs/pull/103740

This took a while to fix, because
 - cachix was broken. That's what I started on, proposing a different fix, but my effort was duplicated
 - GHC 8.10 / Cabal 3.2.0.0 combination was broken wrt cxx-sources and inline-c-cpp
 - cachix forced an update of protolude but the updates also broke my tooling, making the migration needlessly time consuming
 - the update required a new release and my release tooling also broke with the update

Please, please, please _announce_ default GHC upgrades and allow some time for maintainers to actually fix packages before breaking master.

Some (many?) users regard nixos-unstable as a rolling release, so we should at least make *some* effort to allow fixes.

That said, I do immensely appreciate @peti's and other maintainers' efforts.

I just hope that with the next upgrade you could give us some time to fix things. IIRC something like that was mentioned in the live stream.
This upgrade really took the better part of a week to make work. I don't know where I'd have been if I had to do this before the Cabal 3.2.1.0 update...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (out of tree, cabal2nix)
   - [x] macOS (out of tree, cabal2nix)
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105140
base-commit: c20f7f897204f1fe98cf0532e49361d3847a3deb
