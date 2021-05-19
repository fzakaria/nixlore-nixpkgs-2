From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mixRelease: integrate mix2nix
Date: Wed, 19 May 2021 01:30:33 +0000
Message-ID: <123606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123606
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Integrate mix2nix into mixRelease

This changes a little the api for mixRelease, it still accepts a fixed-output-derivation for dependencies, however the attribute name is changed to `mixFodDeps`.

As of the time of opening this PR, mix2nix is still not merged, so this is a little early.

In order to test you can with the following
```
  mixNixDeps = import ./deps.nix { inherit pkgs; };
# then inside your beamPackages.mixRelease rec {
   inherit mixNixDeps;
```
@minijackson this will impact one of your existing PR, so copying you. It should be just a parameter name change though.

@ydlr I'm not sure how you want to use mix2nix, but hopefully this should make it easy for you to integrate with an elixir project.

@NixOS/beam posting this early so people have enough time to comment. This is (IMO) the last step in integrating mix2nix in nixpkgs. It provides a simple way to use it with mixRelease. I have done limited testing, but planning on testing more thoroughly in the next few days.

@petabyteboy @cw789 @afontaine  you might be interested

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123606
base-commit: 5b4915fb7a74ae13be2f9eb40a224f2005da2a4f
