From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rebar3Relx: ignore deps in other profiles
Date: Sun, 06 Jun 2021 15:42:48 +0000
Message-ID: <125965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125965
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change switches from modifying `rebar.{config,lock}` to prevent dependencies from being fetched, to modifying rebar3 to respect the env var `REBAR_IGNORE_DEPS`. This is more powerful, since it allows us to ignore dependencies in other profiles (such as test). The usefulness of this is demonstrated by adding `checkPhase` to rebar3 and erlang-ls.

In #119452 we decided not to include a rebar3 plugin directly in the `nixpkgs` repo, however in this case I feel it is the right thing to do because it's more of a patch than a plugin; functionality-wise it's very similar to the existing `skip-plugins.patch`. @gleber do you have any thoughts on this?

The rebar-deps.nix files in this PR were generated using erlang-nix/rebar3_nix#5, I had to make this change to get `proper` to build, and I think it is a generally useful change. @gleber if you agree with those changes should we release a new version and update `rebar3_nix` in nixpkgs?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125965
base-commit: 4044744e2e3e07bd46c17c1265bbe9e5ff257f1b
